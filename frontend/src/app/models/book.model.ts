export interface Book {
  id: string;
  title: string;
  author: string;
  description?: string;
  publishedAt: string;
  coverUrl?: string;
  createdAt: string;
  updatedAt: string;
}

export interface CreateBookRequest {
  title: string;
  author: string;
  description?: string;
  publishedAt: string;
  coverUrl?: string;
}

export interface UpdateBookRequest {
  title?: string;
  author?: string;
  description?: string;
  publishedAt?: string;
  coverUrl?: string;
}
