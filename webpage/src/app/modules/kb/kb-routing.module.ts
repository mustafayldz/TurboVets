import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { KbComponent } from './kb.component';

const routes: Routes = [{ path: '', component: KbComponent }];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class KbRoutingModule { }
