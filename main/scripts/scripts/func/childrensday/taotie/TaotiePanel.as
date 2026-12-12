package func.childrensday.taotie
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.childrensday.ChildrensDayData;
   import func.childrensday.ChildrensDayModule;
   import ui.adventure.AdventureMapContorl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class TaotiePanel
   {
      
      private static const REWARD_COUNT:int = 7;
      
      private var m_content:MovieClip;
      
      private var m_mcRewardVec:Vector.<F_absGrid>;
      
      private var m_btnGoAdventure:F_button;
      
      public function TaotiePanel(param1:MovieClip)
      {
         var _loc2_:int = 0;
         var _loc3_:PropBaseData = null;
         super();
         m_content = param1;
         m_mcRewardVec = new Vector.<F_absGrid>();
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            m_mcRewardVec.push(new F_absGrid(_loc2_,m_content["fla_mcReward" + (_loc2_ + 1)]));
            if(ChildrensDayData.zongziArr[_loc2_])
            {
               _loc3_ = GameData.g_propList.getProp(ChildrensDayData.zongziArr[_loc2_]);
               m_mcRewardVec[_loc2_].addOrUpdateIcon(_loc3_);
            }
            else
            {
               m_mcRewardVec[_loc2_].getSelf().visible = false;
            }
            _loc2_++;
         }
         m_btnGoAdventure = new F_button(m_content["fla_btnGoAdventure"] as SimpleButton);
         m_btnGoAdventure.addEventListener("click",onGoTaotie);
      }
      
      private function onGoTaotie(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(111202);
         ChildrensDayModule.getInstance().closePanel();
      }
      
      public function refresh() : void
      {
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

