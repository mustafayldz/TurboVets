import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

import { KbRoutingModule } from './kb-routing.module';
import { KbComponent } from './kb.component';
import { KbEditorComponent } from './kb-editor/kb-editor.component';

@NgModule({
  declarations: [],
  imports: [
    CommonModule,
    KbRoutingModule,
    FormsModule,
    KbComponent,
    KbEditorComponent,
  ],
})
export class KbModule {}
