package newFunc.miaoStore
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.fishinginsongjiang.FishingInSongJiangControll;
   import newFunc.mentalMethod.MentalMethodControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class YishiMixPanel extends CommonWindow
   {
      
      private var m_content:MovieClip;
      
      private var m_btnClose:F_button;
      
      private var m_btnMix:F_button;
      
      private var m_yishiPiece:F_absGrid;
      
      private var m_yishi:F_absGrid;
      
      private var m_txtCost1:TextField;
      
      private var m_txtCost2:TextField;
      
      private var m_textCostF:int;
      
      public function YishiMixPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         m_btnClose = new F_button(m_content["fla_btnClose"] as SimpleButton);
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_yishiPiece = new F_absGrid(0,m_content["fla_YishiPiece"]);
         m_yishiPiece.addOrUpdateIconByPropId(30202);
         m_yishi = new F_absGrid(0,m_content["fla_Yishi"]);
         m_yishi.addOrUpdateIconByPropId(30203);
         m_txtCost1 = m_content["fla_txtCost1"];
         m_txtCost2 = m_content["fla_txtCost2"];
         m_btnMix = new F_button(m_content["fla_mixYishi"] as SimpleButton);
         m_btnMix.addEventListener("click",onBtnMixClicked);
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         m_textCostF = FishingInSongJiangControll.instance.m_suipianNum;
         m_txtCost1.text = m_textCostF + "/68";
         m_txtCost2.text = int(FishingInSongJiangControll.instance.m_suipianNum / 68);
      }
      
      private function onBtnMixClicked(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(int(m_txtCost2.text) < 1)
         {
            PromptControl.getInstance().autoDestroyText("遗石碎屑不足,请先前往获取遗石碎屑");
            return;
         }
         _loc2_ = m_textCostF;
         MentalMethodControl.getInstance().openComposeYishiPanel(_loc2_);
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
   }
}

