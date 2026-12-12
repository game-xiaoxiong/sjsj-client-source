package func.ThirteenHours
{
   import data.Adventure.AdventureModel;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.ThirteenHours.TimeTravelCorridor.TimeTravelCorridorControl;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   
   public class CardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_mcItem:MovieClip;
      
      private var m_txtCount:TextField;
      
      private var m_index:int;
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      private var frameBg:int = 1;
      
      private var m_obj:Object;
      
      private var m_arr:Array;
      
      public function CardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_obj = ThirteenHoursControl.getInstance().getAutumnHarvestFruitDataById(1);
         m_mcItem = m_content["fla_mcItem"];
         m_mcItem.gotoAndStop(1);
         if(m_index != 1)
         {
            m_txtCount = m_mcItem["fla_txtCount"];
         }
         m_content.gotoAndStop(1);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_content.addEventListener("click",onClick);
         var _loc1_:String = m_obj["PassId1"];
         m_arr = _loc1_.split(",");
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(m_obj["PassId2"]);
         switch(m_index - 1)
         {
            case 0:
               if(AdventureModel.getInstance().checkAdventureOpenStatus(m_arr[0]))
               {
                  if(AdventureModel.getInstance().checkAdventureOpenStatus(m_arr[1]))
                  {
                     _loc3_ = int(m_arr[2]);
                     if(AdventureModel.getInstance().checkAdventureOpenStatus(m_arr[2]) && m_index != 3)
                     {
                        PromptControl.getInstance().autoDestroyText("已完成全部剧情");
                     }
                  }
                  else
                  {
                     _loc3_ = int(m_arr[1]);
                  }
               }
               else
               {
                  _loc3_ = int(m_arr[0]);
               }
               AdventureMapContorl.getInstance().openToPass(_loc3_);
               ThirteenHoursControl.getInstance().closePanel();
               break;
            case 1:
               AdventureMapContorl.getInstance().openToPass(_loc2_);
               ThirteenHoursControl.getInstance().closePanel();
               break;
            case 2:
               TimeTravelCorridorControl.getInstance().openPanel();
         }
      }
      
      public function update() : void
      {
         m_mcItem.gotoAndStop(1);
         if(m_index == 1)
         {
            if(AdventureModel.getInstance().checkAdventureOpenStatus(m_arr[0]))
            {
               m_mcItem.gotoAndStop(2);
               if(AdventureModel.getInstance().checkAdventureOpenStatus(m_arr[1]))
               {
                  m_mcItem.gotoAndStop(3);
               }
            }
         }
         if(m_index == 2)
         {
            m_txtCount.text = AdventureModel.getInstance().getLeaveEnterTime(int(m_obj["PassId2"])) + "/" + AdventureModel.getInstance().getLimitCount(int(m_obj["PassId2"]));
         }
         if(m_index == 3)
         {
            m_txtCount.text = int(1 - TimeTravelCorridorControl.getInstance().m_finishPass1) + "/1";
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(m_index != 2)
         {
            if(frameBg >= 20)
            {
               frameBg = 1;
            }
            AnimationBgEnter();
         }
         m_content.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_content.removeEventListener("enterFrame",onEnterFrameBg);
         if(m_index != 2 && frameBg >= 10)
         {
            AnimationBgOut();
         }
         m_content.filters = null;
      }
      
      private function AnimationBgEnter() : void
      {
         m_content.addEventListener("enterFrame",onEnterFrameBg);
      }
      
      protected function onEnterFrameBg(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(frameBg >= 10)
         {
            _loc2_.gotoAndStop(10);
            _loc2_.removeEventListener("enterFrame",onEnterFrameBg);
         }
         else
         {
            frameBg += 1;
            _loc2_.gotoAndStop(frameBg);
         }
         trace("frameBgEnter:" + frameBg);
      }
      
      private function AnimationBgOut() : void
      {
         m_content.addEventListener("enterFrame",onOutFrameBg);
      }
      
      protected function onOutFrameBg(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(frameBg >= 20)
         {
            _loc2_.gotoAndStop(20);
            _loc2_.removeEventListener("enterFrame",onOutFrameBg);
         }
         else
         {
            frameBg += 1;
            _loc2_.gotoAndStop(frameBg);
         }
         trace("frameBgOut:" + frameBg);
      }
   }
}

