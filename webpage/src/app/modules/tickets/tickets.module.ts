import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { TicketsRoutingModule } from './tickets-routing.module';
import { TicketsComponent } from './tickets.component';
import { TicketViewerComponent } from './ticket-viewer/ticket-viewer.component';

@NgModule({
  declarations: [],
  imports: [
    CommonModule,
    TicketsRoutingModule,
    TicketsComponent,
    TicketViewerComponent,
  ],
})
export class TicketsModule {}
