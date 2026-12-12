package ui.room.PKKing.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonSubUI;
   import ui.room.PKKing.PKKingControl;
   import ui.room.PKKing.PKKingSoulData;
   import wx.core.UIComponent;
   
   public class SoulMaskUI extends CommonSubUI
   {
      
      private var m_mcMask:MovieClip;
      
      private var m_startx:int = -228;
      
      private var m_endx:int = 59;
      
      public function SoulMaskUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_mcMask = m_content["fla_mcMask"];
         m_mcMask.x = m_startx;
         m_content.mouseChildren = false;
         m_content.mouseEnabled = false;
      }
      
      override public function abs_addInit() : void
      {
         super.abs_addInit();
      }
      
      override public function abs_removeInit() : void
      {
         super.abs_removeInit();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc1_:PKKingSoulData = PKKingControl.getInstance().soulFuncData;
         var _loc2_:int = _loc1_.fightWill / 100 * (m_endx - m_startx);
         m_mcMask.x = m_startx + _loc2_;
      }
   }
}

