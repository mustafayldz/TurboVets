import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { marked } from 'marked';

@Component({
  selector: 'app-kb-editor',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './kb-editor.component.html',
  styleUrls: ['./kb-editor.component.css'],
})
export class KbEditorComponent implements OnInit {
  text: string = '';
  articleTitle: string = '';
  savedMessage: string = '';

  constructor() {}

  ngOnInit(): void {
    // Load from localStorage if exists
    const saved = localStorage.getItem('kb-article');
    if (saved) {
      const data = JSON.parse(saved);
      this.text = data.content || '';
      this.articleTitle = data.title || '';
    } else {
      // Default example content
      this.text = `# How to reset the POS device

1. Hold the power button for 10 sec  
2. Wait until screen flashes  
3. Restart normally

**Important:** Make sure to save any pending transactions first.`;
    }
  }

  renderMarkdown(input: string) {
    return marked.parse(input || '');
  }

  saveArticle() {
    const article = {
      title: this.articleTitle || 'Untitled Article',
      content: this.text,
      savedAt: new Date().toISOString(),
    };

    // Save to localStorage
    localStorage.setItem('kb-article', JSON.stringify(article));

    // Console log for demo
    console.log('📝 Knowledge Base Article Saved:', article);

    // Show success message
    this.savedMessage = '✅ Article saved successfully!';
    setTimeout(() => {
      this.savedMessage = '';
    }, 3000);
  }

  clearArticle() {
    if (confirm('Are you sure you want to clear the article?')) {
      this.text = '';
      this.articleTitle = '';
      localStorage.removeItem('kb-article');
    }
  }
}
