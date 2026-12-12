package ui.newTower.ui
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonSubUI;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class FootPrintUI extends CommonSubUI
   {
      
      private var m_mcLeft:MovieClip;
      
      private var m_mcRight:MovieClip;
      
      private var m_show:MovieClip;
      
      private var m_hide:MovieClip;
      
      private var m_notHide:Boolean = false;
      
      public function FootPrintUI(param1:MovieClip, param2:UIComponent, param3:int = 0)
      {
         super(param1,param2,param3);
         m_mcLeft = m_content["fla_mcLeft"];
         m_mcRight = m_content["fla_mcRight"];
      }
      
      public function rotate(param1:Number) : void
      {
         m_content.rotation = param1;
      }
      
      public function startShowLeftOrRight(param1:int, param2:Boolean = false) : void
      {
         m_notHide = param2;
         switch(param1 - -1)
         {
            case 0:
               m_show = m_mcRight;
               m_hide = m_mcLeft;
               break;
            case 2:
               m_show = m_mcLeft;
               m_hide = m_mcRight;
         }
         m_mcLeft.alpha = 0;
         m_mcRight.alpha = 0;
         TweenUtil.tweenTo(m_show,0.2,{
            "alpha":0.8,
            "onComplete":onShowLeft
         });
      }
      
      private function onShowLeft(param1:*) : void
      {
         TweenUtil.tweenTo(m_hide,0.2,{
            "alpha":0.8,
            "onComplete":onHideRight
         },0.2);
      }
      
      private function onHideRight(param1:*) : void
      {
         if(m_notHide)
         {
            return;
         }
         TweenUtil.tweenTo(m_show,0.5,{
            "alpha":0,
            "onComplete":onHideLeft
         });
      }
      
      private function onHideLeft(param1:*) : void
      {
         TweenUtil.tweenTo(m_hide,0.5,{"alpha":0});
      }
      
      public function hideFootPrint() : void
      {
         TweenUtil.tweenTo(m_mcLeft,0.2,{"alpha":0});
         TweenUtil.tweenTo(m_mcRight,0.2,{"alpha":0});
      }
   }
}

