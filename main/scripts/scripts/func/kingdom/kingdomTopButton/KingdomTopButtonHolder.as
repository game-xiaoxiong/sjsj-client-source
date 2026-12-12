package func.kingdom.kingdomTopButton
{
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import func.kingdom.KingdomModule;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class KingdomTopButtonHolder extends CommonSubUI
   {
      
      private var m_btnVec:Vector.<KingdomTopButton>;
      
      private var m_currentLoadCount:int = 0;
      
      private var m_firstX:int = 0;
      
      private var m_firstY:int = -5;
      
      private var m_xGap:int = 0;
      
      public function KingdomTopButtonHolder(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnVec = new Vector.<KingdomTopButton>();
         initBtn();
      }
      
      private function initBtn() : void
      {
         var _loc1_:int = 0;
         pushBtn(new KingdomTopButton("KingdomTopPanel_RewardPack",null,m_parentPanel,3));
         _loc1_ = 0;
         while(_loc1_ < m_btnVec.length)
         {
            m_btnVec[_loc1_].addEventListener("complete",onSubUIComplete);
            m_btnVec[_loc1_].startLoad();
            _loc1_++;
         }
      }
      
      private function pushBtn(param1:KingdomTopButton) : void
      {
         m_btnVec.push(param1);
         KingdomTopButtonControl.getInstance().pushInDic(param1);
      }
      
      private function onSubUIComplete(param1:Event) : void
      {
         var _loc2_:KingdomTopButton = param1.currentTarget as KingdomTopButton;
         m_content.addChild(_loc2_.content);
         m_currentLoadCount = m_currentLoadCount + 1;
         if(m_currentLoadCount == m_btnVec.length)
         {
            afterAllLoad();
         }
      }
      
      private function afterAllLoad() : void
      {
         resetButtonPos();
      }
      
      public function resetButtonPos() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = -1;
         _loc1_ = 0;
         while(_loc1_ < m_btnVec.length)
         {
            if(m_btnVec[_loc1_].visible != false)
            {
               if(_loc2_ == -1)
               {
                  m_btnVec[_loc1_].x = m_firstX;
                  m_btnVec[_loc1_].y = m_firstY;
               }
               else
               {
                  m_btnVec[_loc1_].x = m_btnVec[_loc2_].x - m_btnVec[_loc1_].content.width - m_xGap;
                  switch(_loc1_ - 2)
                  {
                     case 0:
                        m_btnVec[_loc1_].y = -13;
                        break;
                     default:
                        m_btnVec[_loc1_].y = 0;
                  }
               }
               _loc2_ = _loc1_;
            }
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         var _loc1_:int = 0;
         super.abs_update();
         if(KingdomModule.getInstance().checkIsRecover())
         {
            this.visible = true;
         }
         else
         {
            this.visible = false;
         }
         _loc1_ = 0;
         while(_loc1_ < m_btnVec.length)
         {
            m_btnVec[_loc1_].readyToUpdate();
            _loc1_++;
         }
      }
   }
}

