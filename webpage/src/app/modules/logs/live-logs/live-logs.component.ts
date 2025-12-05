import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-live-logs',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './live-logs.component.html',
  styleUrls: ['./live-logs.component.css'],
})
export class LiveLogsComponent implements OnInit {
  logs: string[] = [];

  constructor() {}

  ngOnInit(): void {
    setInterval(() => {
      this.logs.push('Event: ' + Math.random().toString(36).substring(2));
      this.scrollToBottom();
    }, 2000);
  }

  scrollToBottom() {
    setTimeout(() => {
      const panel = document.getElementById('log-panel');
      if (panel) panel.scrollTop = panel.scrollHeight;
    });
  }
}
