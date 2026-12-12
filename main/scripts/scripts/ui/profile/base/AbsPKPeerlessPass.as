package ui.profile.base
{
   import cfg.Global;
   import flash.display.MovieClip;
   import wx.core.UIComponent;
   
   public class AbsPKPeerlessPass extends UIComponent
   {
      
      private var m_mcView:MovieClip;
      
      private const curPoint:Array = [0,30,60,90];
      
      private var m_curProgress:MovieClip;
      
      private var m_mcActive:MovieClip;
      
      private var m_value:int;
      
      private var m_valueMax:int = 90;
      
      private var m_activeSingle:* = new Vector.<MovieClip>();
      
      public function AbsPKPeerlessPass()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         super.createChildren();
         this.m_mcView = Global.g_ResourcesManager.getResForDisObj("SJ_PKView_Peerless_Pass") as MovieClip;
         addElement(m_mcView);
         m_curProgress = m_mcView["fla_mcBar"];
         m_curProgress.gotoAndStop(0);
         m_mcActive = m_mcView["fla_mcActive"];
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_activeSingle.push(m_mcView["fla_mcActiveS" + (_loc1_ + 1)] as MovieClip);
            m_activeSingle[_loc1_].visible = true;
            _loc1_++;
         }
      }
      
      public function onShow(param1:Boolean) : void
      {
         m_mcView.visible = param1;
      }
      
      public function setGMPVisable(param1:Boolean) : void
      {
         this.onShow(param1);
      }
      
      public function setNowValue(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         if(m_value == param1)
         {
            return;
         }
         if(param1 < 0)
         {
            param1 = 0;
         }
         m_value = param1;
         m_curProgress.gotoAndStop(m_value);
         _loc2_ = curPoint.length - 1;
         while(_loc2_ >= 0)
         {
            if(m_value >= curPoint[_loc2_])
            {
               break;
            }
            _loc2_--;
         }
         if(!m_mcActive)
         {
            return;
         }
         if(m_value >= m_valueMax)
         {
            if(!m_mcActive.visible)
            {
               m_mcActive.visible = true;
               m_mcActive.play();
            }
            _loc2_ = 0;
            while(_loc2_ < 2)
            {
               if(m_activeSingle[_loc2_].visible)
               {
                  m_activeSingle[_loc2_].visible = false;
                  m_activeSingle[_loc2_].stop();
               }
               _loc2_++;
            }
         }
         else
         {
            if(m_mcActive.visible)
            {
               m_mcActive.stop();
               m_mcActive.visible = false;
            }
            _loc2_ = 0;
            while(_loc2_ < 2)
            {
               if(m_activeSingle[_loc2_].visible)
               {
                  m_activeSingle[_loc2_].visible = false;
                  m_activeSingle[_loc2_].stop();
               }
               if(m_activeSingle[_loc2_].visible != m_value >= curPoint[_loc2_ + 1])
               {
                  m_activeSingle[_loc2_].visible = m_value >= curPoint[_loc2_ + 1];
                  if(m_activeSingle[_loc2_].visible)
                  {
                     m_activeSingle[_loc2_].play();
                  }
                  else
                  {
                     m_activeSingle[_loc2_].stop();
                  }
               }
               _loc2_++;
            }
         }
      }
   }
}

