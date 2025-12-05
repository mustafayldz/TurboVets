import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { LiveLogsComponent } from './live-logs/live-logs.component';

@Component({
  selector: 'app-logs',
  standalone: true,
  imports: [CommonModule, LiveLogsComponent],
  templateUrl: './logs.component.html',
  styleUrls: ['./logs.component.css'],
})
export class LogsComponent implements OnInit {
  constructor() {}

  ngOnInit(): void {}
}
