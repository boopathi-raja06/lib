import { Component, OnInit } from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { ActivatedRoute, Router } from '@angular/router';
import { BookService } from '../../services/book.service';

@Component({
  selector: 'app-book-form',
  templateUrl: './book-form.component.html',
  styleUrls: ['./book-form.component.scss']
})
export class BookFormComponent implements OnInit {
  bookForm!: FormGroup;
  loading = false;
  error = '';
  isEditMode = false;
  bookId: string | null = null;

  constructor(
    private fb: FormBuilder,
    private bookService: BookService,
    private router: Router,
    private route: ActivatedRoute
  ) {}

  ngOnInit(): void {
    this.bookId = this.route.snapshot.params['id'];
    this.isEditMode = !!this.bookId;

    this.bookForm = this.fb.group({
      title: ['', Validators.required],
      author: ['', Validators.required],
      description: [''],
      publishedAt: ['', Validators.required],
      coverUrl: ['']
    });

    if (this.isEditMode && this.bookId) {
      this.loadBook(this.bookId);
    }
  }

  loadBook(id: string): void {
    this.loading = true;
    this.bookService.getBookById(id).subscribe({
      next: (book) => {
        this.bookForm.patchValue({
          title: book.title,
          author: book.author,
          description: book.description,
          publishedAt: book.publishedAt.split('T')[0],
          coverUrl: book.coverUrl
        });
        this.loading = false;
      },
      error: (err) => {
        this.error = 'Failed to load book';
        this.loading = false;
      }
    });
  }

  onSubmit(): void {
    if (this.bookForm.invalid) {
      Object.keys(this.bookForm.controls).forEach(key => {
        this.bookForm.get(key)?.markAsTouched();
      });
      return;
    }

    this.loading = true;
    this.error = '';

    const bookData = this.bookForm.value;

    if (this.isEditMode && this.bookId) {
      this.bookService.updateBook(this.bookId, bookData).subscribe({
        next: () => {
          this.router.navigate(['/books', this.bookId]);
        },
        error: (err) => {
          this.error = err.error?.message || 'Failed to update book';
          this.loading = false;
        }
      });
    } else {
      this.bookService.createBook(bookData).subscribe({
        next: (book) => {
          this.router.navigate(['/books', book.id]);
        },
        error: (err) => {
          this.error = err.error?.message || 'Failed to create book';
          this.loading = false;
        }
      });
    }
  }

  cancel(): void {
    if (this.isEditMode && this.bookId) {
      this.router.navigate(['/books', this.bookId]);
    } else {
      this.router.navigate(['/books']);
    }
  }
}
