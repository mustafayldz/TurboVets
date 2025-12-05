import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { TicketViewerComponent } from './ticket-viewer/ticket-viewer.component';

@Component({
  selector: 'app-tickets',
  standalone: true,
  imports: [CommonModule, TicketViewerComponent],
  templateUrl: './tickets.component.html',
  styleUrls: ['./tickets.component.css'],
})
export class TicketsComponent implements OnInit {
  constructor() {}

  ngOnInit(): void {}
}
