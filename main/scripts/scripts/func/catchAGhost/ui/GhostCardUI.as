package func.catchAGhost.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.catchAGhost.CatchAGhostControl;
   import func.catchAGhost.data.CatchAGhostData;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class GhostCardUI extends CommonSubUI
   {
      
      public static const STATUS_CLOSE:int = 1;
      
      public static const STATUS_OPEN:int = 2;
      
      private var m_funcData:CatchAGhostData;
      
      private var m_btn:SimpleButton;
      
      private var m_mc:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_status:int = 0;
      
      public function GhostCardUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_funcData = CatchAGhostControl.getInstance().funcData;
         m_btn = m_content["fla_btn"];
         m_mc = m_content["fla_mc"];
         m_grid = new F_absGrid(0,m_mc["fla_grid"]);
         m_btn.addEventListener("click",onBtnClick);
      }
      
      public function update() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc1_:Boolean = m_funcData.gridFlagArr.indexOf(m_uiIndex) != -1;
         if(_loc1_)
         {
            if(m_status != 2)
            {
               m_status = 2;
               m_btn.visible = false;
               m_mc.visible = true;
               m_mc.gotoAndPlay(1);
               _loc2_ = GameData.g_propList.getProp(m_funcData.getAvatarId(m_uiIndex));
               m_grid.addOrUpdateIcon(_loc2_);
            }
         }
         else
         {
            m_status = 1;
            m_btn.visible = true;
            m_mc.visible = false;
         }
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
         switch(m_status)
         {
            case 0:
               PromptControl.getInstance().debugText("数据未就绪");
               break;
            case 1:
               CatchAGhostControl.getInstance().requestOpenGird(m_uiIndex);
               PromptControl.getInstance().debugText("未打开");
               break;
            case 2:
               PromptControl.getInstance().debugText("已打开");
         }
      }
   }
}

