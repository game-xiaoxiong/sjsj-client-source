package func.OrbmentStoneActivity
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import ui.prompt.PromptControl;
   
   public class OrbmentStoneItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,15,15,6,1,true)];
      
      private var m_activityDay:int;
      
      private var openCrystal:Boolean = true;
      
      public function OrbmentStoneItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_content.addEventListener("click",onClick);
         m_content.gotoAndStop(1);
         m_content.buttonMode = true;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_activityDay < m_index)
         {
            PromptControl.getInstance().autoDestroyText(int(m_index - m_activityDay) + "天后开启激活");
         }
         else if(openCrystal)
         {
            OrbmentStoneControl.getInstance().openCrystalPanel(m_index);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("已激活");
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_content.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_content.filters = null;
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         m_activityDay = OrbmentStoneControl.getInstance().m_activityDay;
         if(m_activityDay >= m_index)
         {
            m_content.gotoAndStop(3);
         }
         var _loc2_:Array = [];
         _loc2_ = OrbmentStoneControl.getInstance().m_activityList;
         if(_loc2_)
         {
            _loc1_ = 0;
            while(_loc1_ < _loc2_.length)
            {
               if(_loc2_[_loc1_] == m_index)
               {
                  m_content.gotoAndStop(4);
                  openCrystal = false;
               }
               _loc1_++;
            }
         }
      }
   }
}

