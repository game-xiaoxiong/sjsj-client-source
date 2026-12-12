package func.survivalChallenge
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SurvivalChallengeResultPanel extends CommonWindow
   {
      
      private var m_textCurFloor:F_label;
      
      private var m_textTime:F_label;
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var m_btnConfirm:F_button;
      
      private var m_textMonCount:F_label;
      
      public function SurvivalChallengeResultPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnConfirm = new F_button(m_mainView["fla_btnConfirm"] as SimpleButton);
         m_textCurFloor = new F_label(m_mainView["fla_textCurFloor"] as TextField);
         m_textTime = new F_label(m_mainView["fla_textTime"] as TextField);
         m_rewardVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_rewardVec.push(new F_absGrid(_loc1_,m_mainView["fla_mcReward" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_textMonCount = new F_label(m_mainView["fla_textMonCount"]);
         m_btnConfirm.addEventListener("click",closeBtn_clickHandler);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SurvivalChallenge";
         mainViewClass = "SurvivalChallenge_Result_Mc";
         hasMask = true;
         m_barType = 2;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc2_:int = 0;
         var _loc4_:PropBaseData = null;
         super.updateWhenMainDataChange();
         var _loc1_:SurvivalData = SurvivalChallengeControl.getInstance().survivalData;
         this.m_textCurFloor.text = _loc1_.index + "波";
         var _loc6_:int = _loc1_.time / 60;
         var _loc5_:int = _loc1_.time % 60;
         var _loc3_:String = "";
         if(_loc6_ > 0)
         {
            _loc3_ += _loc6_ + "分";
         }
         this.m_textTime.text = _loc3_ + _loc5_ + "秒";
         this.m_textMonCount.text = _loc1_.monCount.toString();
         _loc2_ = 0;
         while(_loc2_ < m_rewardVec.length)
         {
            if(_loc1_.rewardList[_loc2_])
            {
               _loc4_ = GameData.g_propList.getProp(_loc1_.rewardList[_loc2_][0]);
               _loc4_.curHeapNum = _loc1_.rewardList[_loc2_][1];
               m_rewardVec[_loc2_].addOrUpdateIcon(_loc4_);
               m_rewardVec[_loc2_].visible = true;
            }
            else
            {
               m_rewardVec[_loc2_].visible = false;
            }
            _loc2_++;
         }
      }
   }
}

