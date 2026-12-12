package func.catchAGhost.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class RuleShapeUI extends CommonSubUI
   {
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      public function RuleShapeUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_gridVec = new Vector.<F_absGrid>();
         (m_content as MovieClip).stop();
      }
      
      public function updateByAvatarId(param1:*, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         (m_content as MovieClip).gotoAndStop(param2);
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            if(m_content["fla_mcShape"]["fla_grid" + _loc3_])
            {
               m_gridVec.push(new F_absGrid(0,m_content["fla_mcShape"]["fla_grid" + _loc3_]));
            }
            _loc3_++;
         }
         var _loc5_:PropBaseData = GameData.g_propList.getProp(param1);
         _loc4_ = 0;
         while(_loc4_ < m_gridVec.length)
         {
            m_gridVec[_loc4_].addOrUpdateIcon(_loc5_);
            _loc4_++;
         }
      }
   }
}

