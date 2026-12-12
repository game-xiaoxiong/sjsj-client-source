package ui.room.PKKing.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonSubUI;
   import ui.room.PKKing.PKKingControl;
   import ui.room.PKKing.PKKingSoulData;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class FightProgressUI extends CommonSubUI
   {
      
      private static const TOTAL_FRAME:int = 10;
      
      private var m_txtFightWill:F_label;
      
      public function FightProgressUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_txtFightWill = new F_label(m_content["fla_txtFightWill"]);
         m_txtFightWill.bold = true;
         (m_content as MovieClip).gotoAndStop(1);
         m_txtFightWill.text = "0/100";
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
         m_txtFightWill.text = _loc1_.fightWill + "/" + 100;
         var _loc2_:int = Math.floor(_loc1_.fightWill / 100 * 10);
         (m_content as MovieClip).gotoAndStop(_loc2_);
      }
   }
}

