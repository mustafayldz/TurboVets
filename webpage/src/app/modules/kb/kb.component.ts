import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { KbEditorComponent } from './kb-editor/kb-editor.component';

@Component({
  selector: 'app-kb',
  standalone: true,
  imports: [CommonModule, KbEditorComponent],
  templateUrl: './kb.component.html',
  styleUrls: ['./kb.component.css'],
})
export class KbComponent implements OnInit {
  constructor() {}

  ngOnInit(): void {}
}
