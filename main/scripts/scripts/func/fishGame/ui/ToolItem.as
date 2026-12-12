package func.fishGame.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.fishGame.FishGameControl;
   import func.fishGame.data.FishGameData;
   import func.fishGame.data.PassConfigData;
   import func.fishGame.data.PassConfigDataItem;
   import net.protocol.fishGame.FishGameSend;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class ToolItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_grid:F_absGrid;
      
      private var m_txtScore:F_label;
      
      private var m_currentScore:int;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_prop:PropBaseData;
      
      public function ToolItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_grid = new F_absGrid(m_index,m_content["fla_gridTool"]);
         m_txtScore = new F_label(m_content["fla_txtScore"]);
         m_btnBuy = m_content["fla_btnBuy"];
         m_btnBuy.addEventListener("click",onBuy);
         switch(m_index - 1)
         {
            case 0:
               m_prop = GameData.g_propList.getProp(30083);
               break;
            case 1:
               m_prop = GameData.g_propList.getProp(30084);
               break;
            case 2:
               m_prop = GameData.g_propList.getProp(30085);
         }
         m_grid.addOrUpdateIcon(m_prop);
         updateScoreText();
      }
      
      public function updateScoreText() : void
      {
         var _loc1_:FishGameData = FishGameControl.getInstance().funcData;
         var _loc2_:PassConfigDataItem = PassConfigData.getInstance().getItem(_loc1_.currentPass);
         m_txtScore.text = _loc2_.getToolPrice(m_index).toString();
         m_currentScore = _loc2_.getToolPrice(m_index);
         m_content.visible = true;
      }
      
      protected function onBuy(param1:MouseEvent) : void
      {
         var _loc2_:FishGameData = FishGameControl.getInstance().funcData;
         if(_loc2_.score > m_currentScore)
         {
            if(FishGameControl.getInstance().withoutServer)
            {
               _loc2_.score -= m_currentScore;
            }
            else
            {
               FishGameSend.requestBuyTool(m_index);
            }
            m_content.visible = false;
            FishGameControl.getInstance().addBuff(m_index);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("很抱歉，积分不够，无法购买");
         }
      }
   }
}

