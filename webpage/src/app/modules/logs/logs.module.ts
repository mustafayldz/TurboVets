import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { LogsRoutingModule } from './logs-routing.module';
import { LogsComponent } from './logs.component';
import { LiveLogsComponent } from './live-logs/live-logs.component';

@NgModule({
  declarations: [],
  imports: [CommonModule, LogsRoutingModule, LogsComponent, LiveLogsComponent],
})
export class LogsModule {}
