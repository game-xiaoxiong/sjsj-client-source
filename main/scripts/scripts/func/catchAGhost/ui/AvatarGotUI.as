package func.catchAGhost.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import func.catchAGhost.CatchAGhostControl;
   import func.catchAGhost.data.CatchAGhostData;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class AvatarGotUI extends CommonSubUI
   {
      
      private var m_funcData:CatchAGhostData;
      
      private var m_grid:F_absGrid;
      
      private var m_fullVec:Vector.<MovieClip>;
      
      public function AvatarGotUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc4_:int = 0;
         super(param1,param2,param3);
         m_fullVec = new Vector.<MovieClip>();
         m_funcData = CatchAGhostControl.getInstance().funcData;
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         _loc4_ = 1;
         while(_loc4_ <= 4)
         {
            m_fullVec.push(m_content["fla_full" + _loc4_]);
            _loc4_++;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:PropBaseData = null;
         if(m_funcData.curExistAvatarArr[m_uiIndex - 1] == null)
         {
            m_content.visible = false;
         }
         else
         {
            _loc1_ = int(m_funcData.curExistAvatarArr[m_uiIndex - 1]);
            m_content.visible = true;
            _loc2_ = m_funcData.getCurGhostNum(_loc1_);
            _loc3_ = m_funcData.getTotalNumInMap(_loc1_);
            _loc4_ = GameData.g_propList.getProp(m_funcData.indexToAvatarIdDic[_loc1_]);
            m_grid.addOrUpdateIcon(_loc4_);
            showFullGrid(_loc3_);
            lightFullGrid(_loc2_);
         }
      }
      
      private function onOpenRewardPanel() : void
      {
         CatchAGhostControl.getInstance().openRewardPanel();
      }
      
      private function showFullGrid(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1)
         {
            m_fullVec[_loc2_].visible = true;
            _loc2_++;
         }
         _loc3_ = param1;
         while(_loc3_ < 4)
         {
            m_fullVec[_loc3_].visible = false;
            _loc3_++;
         }
      }
      
      private function lightFullGrid(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1)
         {
            m_fullVec[_loc2_].gotoAndStop(2);
            _loc2_++;
         }
         _loc3_ = param1;
         while(_loc3_ < 4)
         {
            m_fullVec[_loc3_].gotoAndStop(1);
            _loc3_++;
         }
      }
   }
}

