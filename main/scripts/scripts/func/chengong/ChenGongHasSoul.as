package func.chengong
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class ChenGongHasSoul
   {
      
      private var m_mcView:MovieClip;
      
      private var m_btnPush:F_button;
      
      private var m_mcGrid:F_absGrid;
      
      private var m_mcFinish:MovieClip;
      
      public function ChenGongHasSoul(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         m_btnPush = new F_button(m_mcView["fla_btnPushSoul"]);
         m_btnPush.addEventListener("click",onPushSoul);
         m_mcGrid = new F_absGrid(0,m_mcView["fla_mcIcon"]);
         m_mcFinish = m_mcView["fla_mcFinish"];
         onShowSoul();
      }
      
      public function setVisible(param1:Boolean) : void
      {
         m_mcView.visible = param1;
         if(param1)
         {
            onShowSoul();
         }
      }
      
      private function onPushSoul(param1:MouseEvent) : void
      {
         var _loc2_:Array = GameData.g_goodsList.getAllItemsByItemId(10083);
         ChooseSoulPanel.getInstance().resetData(_loc2_,"");
         ChooseSoulPanel.getInstance().openChooseSoulPanel(chooseOneSoul);
      }
      
      private function chooseOneSoul(param1:PropBaseData) : void
      {
         if(param1.soulBallQuality != 98)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请放入优+的陈宫武魂");
            return;
         }
         ChooseSoulPanel.getInstance().hide();
         m_mcGrid.addOrUpdateIcon(param1);
         ChenGongController.instance.gotoSec();
      }
      
      private function onShowSoul() : void
      {
         var _loc1_:PropBaseData = null;
         if(m_mcGrid == null)
         {
            return;
         }
         if(ChenGongController.instance.iIsGetEndReward == 1)
         {
            _loc1_ = GameData.g_propList.getProp(10083);
            _loc1_.curHeapNum = 1;
            _loc1_.soulBallLv = 1;
            _loc1_.getDefaultSkill();
            m_mcGrid.addOrUpdateIcon(_loc1_);
            m_mcFinish.visible = true;
         }
         else
         {
            m_mcFinish.visible = false;
         }
      }
   }
}

