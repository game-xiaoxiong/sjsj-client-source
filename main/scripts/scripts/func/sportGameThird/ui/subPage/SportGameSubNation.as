package func.sportGameThird.ui.subPage
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportNationData;
   import func.sportGameThird.data.SportTorchData;
   import func.sportGameThird.ui.SportGameItemNation;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import wx.core.UIComponent;
   
   public class SportGameSubNation extends CommonSubUI
   {
      
      private var m_data:SportTorchData;
      
      private var m_btnEnterHall:SimpleButton;
      
      private var m_mcEndVS:MovieClip;
      
      private var m_text:TextField;
      
      private var m_txtSpyScore:TextField;
      
      private var m_txtSpyScore1:TextField;
      
      private var m_btnBuff:SimpleButton;
      
      private var m_nationItemVec:Vector.<SportGameItemNation>;
      
      public function SportGameSubNation(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnEnterHall = m_content["fla_btnEnterHall"];
         m_btnEnterHall.addEventListener("click",onMouseEnterClick);
         m_btnBuff = m_content["fla_btnBuff"];
         m_btnBuff.addEventListener("click",onMouseBuffClick);
         m_nationItemVec = new Vector.<SportGameItemNation>();
         m_mcEndVS = m_content["fla_mcEndVS"];
         m_mcEndVS.visible = true;
         m_text = m_content["fla_mctext"];
         m_text.visible = false;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_nationItemVec.push(new SportGameItemNation(m_content["fla_mcNation" + _loc1_],m_parentPanel,_loc1_ - 1));
            _loc1_++;
         }
         m_txtSpyScore = m_content["fla_txtSpyTodayScore"];
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "SportGameThirdNation_Mc";
         m_resourceName = "SportGameThirdNation";
      }
      
      private function onMouseBuffClick(param1:MouseEvent) : void
      {
         SportGameThirdControl.getInstance().openCountryBuffPanel();
      }
      
      private function onMouseEnterClick(param1:MouseEvent) : void
      {
         if(SportGameThirdControl.getInstance().nowStep == 4)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("武运会已结束");
         }
         else
         {
            m_parentPanel.hide();
            SportGameThirdControl.getInstance().openPanel(5);
         }
      }
      
      override public function abs_update() : void
      {
         var _loc2_:int = 0;
         super.abs_update();
         _loc2_ = 0;
         while(_loc2_ < m_nationItemVec.length)
         {
            m_nationItemVec[_loc2_].readyToUpdate();
            _loc2_++;
         }
         var _loc1_:SportNationData = SportGameThirdControl.getInstance().dataNation;
         m_txtSpyScore.text = "本国今日被窃取积分:" + _loc1_.spyTodayScore;
      }
   }
}

