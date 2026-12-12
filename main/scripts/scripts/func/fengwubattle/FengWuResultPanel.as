package func.fengwubattle
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class FengWuResultPanel extends CommonWindow
   {
      
      private var m_textCurFloor:F_label;
      
      private var m_textTime:F_label;
      
      private var m_btnConfirm:F_button;
      
      private var m_textMonCount:F_label;
      
      public function FengWuResultPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnConfirm = new F_button(m_mainView["fla_btnConfirm"] as SimpleButton);
         m_textCurFloor = new F_label(m_mainView["fla_textCurFloor"] as TextField);
         m_textTime = new F_label(m_mainView["fla_textTime"] as TextField);
         m_textMonCount = new F_label(m_mainView["fla_textMonCount"]);
         m_btnConfirm.addEventListener("click",closeBtn_clickHandler);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FengWuBattleUI";
         mainViewClass = "FengWuBattle_Result_Mc";
         hasMask = true;
         m_barType = 2;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         var _loc1_:FengWuData = FengWuController.getInstance().fengwuData;
         this.m_textCurFloor.text = "第" + _loc1_.rank + "名";
         this.m_textTime.text = _loc1_.baseNum + "";
         this.m_textMonCount.text = _loc1_.baseNum + "+" + _loc1_.extNum;
      }
   }
}

