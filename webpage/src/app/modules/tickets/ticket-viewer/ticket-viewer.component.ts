import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-ticket-viewer',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './ticket-viewer.component.html',
  styleUrls: ['./ticket-viewer.component.css'],
})
export class TicketViewerComponent implements OnInit {
  tickets = [
    { id: 1, subject: 'Login issue', status: 'Open', createdAt: '2025-01-10' },
    {
      id: 2,
      subject: 'Payment failed',
      status: 'In Progress',
      createdAt: '2025-01-11',
    },
    { id: 3, subject: 'App crash', status: 'Closed', createdAt: '2025-01-12' },
  ];

  filteredTickets = [...this.tickets];

  constructor() {}

  ngOnInit(): void {}

  filter(status: string): void {
    if (status === 'All') {
      this.filteredTickets = [...this.tickets];
    } else {
      this.filteredTickets = this.tickets.filter((t) => t.status === status);
    }
  }
}
