package ui.newTower.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class NewLittleTower extends CommonSubUI
   {
      
      private var m_littleBigFloorVec:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      public function NewLittleTower(param1:DisplayObjectContainer, param2:UIComponent, param3:int = 0)
      {
         var _loc5_:int = 0;
         var _loc4_:MovieClip = null;
         super(param1,param2,param3);
         _loc5_ = 1;
         while(_loc5_ <= 7)
         {
            _loc4_ = m_content["fla_mcBigFloor" + _loc5_];
            m_littleBigFloorVec.push(_loc4_);
            _loc4_.addEventListener("mouseOver",onMouseOver);
            _loc4_.addEventListener("mouseOut",onMouseOut);
            _loc4_.alpha = 0;
            _loc5_++;
         }
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         TweenUtil.tweenTo(_loc2_,0.3,{"alpha":0});
         (m_parentPanel as NewTowerMainView).hideMoveTip();
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         TweenUtil.tweenTo(_loc2_,0.3,{"alpha":1});
         var _loc3_:int = m_littleBigFloorVec.indexOf(_loc2_) + 1;
         (m_parentPanel as NewTowerMainView).showMoveTip(_loc3_,param1.stageX,param1.stageY);
      }
   }
}

