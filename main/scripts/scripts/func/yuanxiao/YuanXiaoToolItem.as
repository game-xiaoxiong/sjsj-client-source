package func.yuanxiao
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class YuanXiaoToolItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_grid:F_absGrid;
      
      private var m_txtScore:F_label;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_prop:PropBaseData;
      
      private var m_iScore:int;
      
      public function YuanXiaoToolItem(param1:MovieClip, param2:int)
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
               m_prop = GameData.g_propList.getProp(30094);
               break;
            case 1:
               m_prop = GameData.g_propList.getProp(30095);
               break;
            case 2:
               m_prop = GameData.g_propList.getProp(30096);
         }
         m_grid.addOrUpdateIcon(m_prop);
         updateScoreText();
      }
      
      public function updateScoreText() : void
      {
         m_iScore = YuanXiaoData.getInstance().getToolMoneyByIndex(m_index);
         m_txtScore.text = "元宵：" + m_iScore;
         m_content.visible = true;
      }
      
      protected function onBuy(param1:MouseEvent) : void
      {
         PromptControl.getInstance().autoDestroyText("本玩法不支持购买道具");
      }
   }
}

