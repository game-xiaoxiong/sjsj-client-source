package func.orbment
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.KeyControl;
   import control.TweenControl;
   import control.pass.PassControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.orbmentTask.OrbmentTaskConfig;
   import ui.evaluate.EvaluateControl;
   import ui.evaluate.TeamEvaluateControl;
   import wx.core.UIComponent;
   
   public class OrbmentGainPanel extends UIComponent implements ITween
   {
      
      private static const WAIT_TIME:int = 1000;
      
      private static const END_WAIT_TIME:int = 1000;
      
      private static const LAST_TIME:int = 5000;
      
      private var offset:int = 8;
      
      private const deltaVal:Number = 1;
      
      private var m_mainView:MovieClip;
      
      private var m_item:OrbmentGainItem;
      
      private var m_gainItem:Vector.<OrbmentGainItem>;
      
      private var m_count:int;
      
      private var m_isEnd:Boolean;
      
      private var m_endCount:int;
      
      private var m_shaking:Boolean;
      
      private var m_shakeCount:Number;
      
      private var m_mainviewClickCount:int = 0;
      
      public function OrbmentGainPanel()
      {
         super();
         this.initName();
         this.addChild(this.m_mainView);
         this.hasMask = true;
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Orbment_Gained") as MovieClip;
         m_gainItem = new Vector.<OrbmentGainItem>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_gainItem.push(new OrbmentGainItem(m_mainView["fla_mcDropItem" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_mainView.addEventListener("click",onMainViewClick);
      }
      
      private function onMainViewClick(param1:MouseEvent) : void
      {
         m_mainviewClickCount = m_mainviewClickCount + 1;
         if(m_mainviewClickCount == 1)
         {
            for each(m_item in m_gainItem)
            {
               m_item.quickEnd();
            }
         }
         else if(m_mainviewClickCount == 2)
         {
            this.hide();
         }
      }
      
      override public function show() : void
      {
         var _loc1_:int = 0;
         m_count = 0;
         m_endCount = 0;
         m_isEnd = false;
         m_shaking = false;
         m_shakeCount = 0;
         offset = 10;
         m_mainView.x = 0;
         m_mainView.y = 0;
         TweenControl.getInstance().addTween(this);
         this.addEventListener("click",onClick);
         KeyControl.addKeyDownListener(onKeyDown);
         m_mainviewClickCount = 0;
         var _loc2_:Boolean = false;
         for each(m_item in m_gainItem)
         {
            _loc1_ = m_item.resetData();
            if(_loc1_ > 0)
            {
               _loc2_ = true;
            }
         }
         super.show();
         if(_loc2_ == false)
         {
            this.hide();
         }
      }
      
      override public function hide() : void
      {
         var _loc1_:int = 0;
         super.hide();
         TweenControl.getInstance().removeTween(this);
         this.removeEventListener("click",onClick);
         KeyControl.removeKeyDownListener(onKeyDown);
         for each(m_item in m_gainItem)
         {
            m_item.clearItem();
         }
         if(staticCFG.currentFightArea == 7)
         {
            if(PassControl.getInstance().cachePassData)
            {
               _loc1_ = int(PassControl.getInstance().cachePassData.id);
               if(OrbmentTaskConfig.getInstance().checkIsOrbmentTask(_loc1_))
               {
                  EvaluateControl.getInstance().openPanel();
               }
               else if(_loc1_ % 10 != 1)
               {
                  TeamEvaluateControl.getInstance().showAdventureEvaluate();
               }
            }
         }
         else if(staticCFG.currentFightArea == 9)
         {
            TeamEvaluateControl.getInstance().showAdventureEvaluate();
         }
         else if(staticCFG.currentFightArea == 10)
         {
            TeamEvaluateControl.getInstance().showAdventureEvaluate();
         }
         else if(staticCFG.currentFightArea != 5)
         {
            EvaluateControl.getInstance().openPanel();
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(staticCFG.currentFightArea != 7)
         {
            KeyControl.removeKeyDownListener(onKeyDown);
            this.removeEventListener("click",onClick);
            this.m_shaking = true;
            this.refresh(4000);
         }
      }
      
      private function onKeyDown(param1:int) : void
      {
         if(param1 == 74 && staticCFG.currentFightArea != 7)
         {
            KeyControl.removeKeyDownListener(onKeyDown);
            this.removeEventListener("click",onClick);
            this.m_shaking = true;
            this.refresh(4000);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_isEnd)
         {
            m_endCount += param1;
            if(m_endCount > 1000)
            {
               this.hide();
            }
         }
         m_count += param1;
         if(m_count > 5000)
         {
            this.hide();
         }
         else if(m_count > 1000)
         {
            m_isEnd = true;
            for each(m_item in m_gainItem)
            {
               if(!m_item.refresh(param1))
               {
                  m_isEnd = false;
               }
            }
         }
         if(staticCFG.currentFightArea == 7)
         {
            m_isEnd = false;
            return;
         }
         if(m_shaking && m_shakeCount < 6)
         {
            if(int(m_shakeCount) % 2 == 0)
            {
               m_mainView.x += offset;
            }
            else
            {
               m_mainView.x -= offset;
               offset -= 2;
            }
            m_shakeCount += 1;
         }
      }
      
      override public function destroy() : void
      {
      }
   }
}

