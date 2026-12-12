package func.fireWork.lottery
{
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_absGrid;
   
   public class FireWorkLotteryItem extends F_displayPlugin
   {
      
      private var m_content:MovieClip;
      
      private var m_mcWish:MovieClip;
      
      private var m_index:int;
      
      private var m_txtName:TextField;
      
      private var m_txtCount:TextField;
      
      private var m_icon:F_absGrid;
      
      private var m_mcBitMap:ResetBitmap;
      
      private var frame:int = 1;
      
      private var frameFilpCard:int = 1;
      
      private var time:int = 1000;
      
      public function FireWorkLotteryItem(param1:MovieClip, param2:int)
      {
         super(param1);
         this.m_content = param1;
         this.m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_mcWish = m_content["fla_mcCardBack"]["fla_mcWish"];
         m_mcWish.visible = false;
         m_txtName = m_content["fla_mcCardBack"]["fla_txtName"];
         m_txtName.visible = false;
         m_txtCount = m_content["fla_mcCardBack"]["fla_txtNum"];
         m_icon = new F_absGrid(0,m_content["fla_mcCardBack"]["fla_mcIcon"]);
      }
      
      private function AnimationStart() : void
      {
         m_content.visible = true;
         m_content.addEventListener("enterFrame",onEnterFrame);
         m_content.gotoAndStop(1);
         frame = 1;
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         if(frame == m_content.totalFrames)
         {
            m_content.gotoAndStop(m_content.totalFrames);
            m_content.removeEventListener("enterFrame",onEnterFrame);
            m_txtName.visible = true;
         }
         else
         {
            if(frame >= 13)
            {
               m_txtName.visible = true;
            }
            else
            {
               m_txtName.visible = false;
            }
            frame += 1;
            m_content.gotoAndStop(frame);
         }
      }
      
      private function AnimationMoveStart() : void
      {
         m_content.visible = true;
         m_content.addEventListener("enterFrame",onEnterFrameMove);
         m_content.gotoAndStop(1);
         frameFilpCard = 1;
      }
      
      protected function onEnterFrameMove(param1:Event) : void
      {
         if(frameFilpCard == m_content.totalFrames)
         {
            m_content.gotoAndStop(m_content.totalFrames);
            m_content.removeEventListener("enterFrame",onEnterFrameMove);
         }
         else
         {
            frameFilpCard += 1;
            m_content.gotoAndStop(frameFilpCard);
            m_txtName.visible = false;
            if(frameFilpCard >= 7)
            {
               m_txtName.visible = true;
            }
         }
      }
      
      public function resetData() : void
      {
         m_content.removeEventListener("enterFrame",onEnterFrame);
         m_content.visible = false;
         frame = 1;
         frameFilpCard = 1;
         time = 100 * (m_index - 1);
         m_content.gotoAndStop(1);
         m_txtName.visible = false;
      }
      
      public function update(param1:Array) : void
      {
         var _prop:PropBaseData;
         var _str:String;
         var _data:Array = param1;
         if(_data != null)
         {
            _prop = GameData.g_propList.getProp(_data[0]);
            m_icon.addOrUpdateIcon(_prop);
            m_txtCount.text = _data[1];
            _str = _prop.name;
            m_txtName.text = _str;
            if(m_index != 0)
            {
               setTimeout(function():void
               {
                  AnimationStart();
               },time);
            }
            else
            {
               AnimationStart();
            }
         }
      }
      
      public function setCardPosition(param1:int) : void
      {
         switch(m_index - 1)
         {
            case 0:
               if(param1 == 1)
               {
                  m_content.x = 449.5;
               }
               if(param1 == 2)
               {
                  m_content.x = 409.75;
               }
               if(param1 == 3)
               {
                  m_content.x = 372.75;
               }
               if(param1 == 4)
               {
                  m_content.x = 330.75;
               }
               break;
            case 1:
               if(param1 == 1)
               {
                  m_content.x = 409.75;
               }
               if(param1 == 2)
               {
                  m_content.x = 488.75;
               }
               if(param1 == 3)
               {
                  m_content.x = 449.5;
               }
               if(param1 == 4)
               {
                  m_content.x = 409.75;
               }
               break;
            case 2:
               if(param1 == 1)
               {
                  m_content.x = 488.75;
               }
               if(param1 == 2)
               {
                  m_content.x = 488.75;
               }
               if(param1 == 3)
               {
                  m_content.x = 527.75;
               }
               if(param1 == 4)
               {
                  m_content.x = 488.75;
               }
         }
      }
   }
}

