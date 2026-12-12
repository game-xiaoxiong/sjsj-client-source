package newFunc.teamHall
{
   import cfg.Global;
   import data.Adventure.AdventureData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class SelectPassGrid
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtPassName:F_label;
      
      private var m_mcSelect:MovieClip;
      
      private var m_data:AdventureData;
      
      public function SelectPassGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtPassName = new F_label(m_content["fla_txtPassName"]);
         m_mcSelect = m_content["fla_mcBG"];
         m_mcSelect.gotoAndStop(1);
         this.m_content.mouseChildren = true;
         this.m_content.mouseEnabled = true;
         this.m_content.buttonMode = true;
         this.m_content.addEventListener("mouseOver",mouseOverHandler);
         this.m_content.addEventListener("mouseOut",mouseOutHandler);
         this.m_content.addEventListener("click",onClickHandler);
         Global.g_LocalEvents.addEventListener("SELECT_PASS_GRID_UPDATE",selectGridUpdate);
      }
      
      private function selectGridUpdate(param1:LocalEvent) : void
      {
         if(this.m_data)
         {
            this.checkSelectStatus();
         }
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         if(!checkTimeEnable())
         {
            return;
         }
         if(!TeamHallControl.getInstance().chenckPassOpen(this.m_data.id))
         {
            return;
         }
         if(TeamHallControl.getInstance().clickPassId != m_data.id)
         {
            TeamHallControl.getInstance().clickPassId = m_data.id;
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SELECT_PASS_GRID_UPDATE"));
         }
      }
      
      private function checkTimeEnable() : Boolean
      {
         var _loc2_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc1_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Array = null;
         var _loc6_:Number = NaN;
         var _loc3_:int = 0;
         switch(int(m_data.id) - 800007)
         {
            case 0:
               _loc2_ = Number(DateManage.getInstance().getTodayTimeStamp(12,30,0));
               _loc7_ = Number(DateManage.getInstance().getTodayTimeStamp(13,30,0));
               _loc1_ = Number(DateManage.getInstance().getTodayTimeStamp(20,0,0));
               _loc4_ = Number(DateManage.getInstance().getTodayTimeStamp(21,0,0));
               _loc5_ = [{
                  "start":_loc2_,
                  "end":_loc7_
               },{
                  "start":_loc1_,
                  "end":_loc4_
               }];
               _loc6_ = Number(DateManage.getInstance().getTime().time);
               _loc3_ = 0;
               while(_loc3_ < _loc5_.length)
               {
                  if(_loc6_ >= _loc5_[_loc3_]["start"] && _loc6_ <= _loc5_[_loc3_]["end"])
                  {
                     return true;
                  }
                  _loc3_++;
               }
               PromptControl.getInstance().autoDestroyText("副本挑战时间为：12:30-13:30 20:00-21:00");
               return false;
            default:
               return true;
         }
      }
      
      private function checkSelectStatus() : void
      {
         if(TeamHallControl.getInstance().clickPassId == m_data.id)
         {
            m_mcSelect.gotoAndStop(2);
         }
         else
         {
            m_mcSelect.gotoAndStop(1);
         }
      }
      
      private function mouseOverHandler(param1:MouseEvent) : void
      {
         if(TeamHallControl.getInstance().clickPassId != m_data.id)
         {
            m_mcSelect.gotoAndStop(2);
         }
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         if(TeamHallControl.getInstance().clickPassId != m_data.id)
         {
            m_mcSelect.gotoAndStop(1);
         }
      }
      
      public function setData(param1:AdventureData) : void
      {
         this.m_data = param1;
         if(param1)
         {
            m_txtPassName.text = param1.title;
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

