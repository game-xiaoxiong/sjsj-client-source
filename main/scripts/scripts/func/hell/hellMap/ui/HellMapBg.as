package func.hell.hellMap.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonSubUI;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class HellMapBg extends CommonSubUI
   {
      
      private var m_normal:MovieClip;
      
      private var m_blue:MovieClip;
      
      private var m_red:MovieClip;
      
      private var m_curCamp:int = -1;
      
      public function HellMapBg(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_blue = m_content["fla_mcBgBlue"];
         m_red = m_content["fla_mcBgRed"];
         m_blue.visible = false;
         m_red.visible = false;
      }
      
      public function changeBg(param1:int) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:MovieClip = null;
         if(param1 == m_curCamp)
         {
            return;
         }
         m_curCamp = param1;
         _loc2_ = param1 == 1 ? m_red : m_blue;
         _loc3_ = param1 == 2 ? m_red : m_blue;
         _loc3_.visible = false;
         _loc2_.visible = true;
         TweenUtil.tweenTo(_loc2_,2,{"alpha":1});
      }
   }
}

