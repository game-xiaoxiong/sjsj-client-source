package func.nation
{
   import control.TimeManage;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.ui.GodCampFuncBtn;
   import func.barracks.protocal.GodCampSend;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class UnitedNationInCamp extends CommonSubUI
   {
      
      private var m_txtCampName:TextField;
      
      private var m_txtCampLv:TextField;
      
      private var m_txtCampCount:TextField;
      
      private var m_txtFood:TextField;
      
      private var m_txtStone:TextField;
      
      private var m_txtBarrackStone:TextField;
      
      private var m_btnChangeName:GodCampFuncBtn;
      
      private var m_btnDonate:GodCampFuncBtn;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_readyDismiss:MovieClip;
      
      private var m_noDismiss:MovieClip;
      
      private var m_txtDismissDeadLine:TextField;
      
      private var m_btnRecover:GodCampFuncBtn;
      
      private var m_btnRecruit:GodCampFuncBtn;
      
      private var m_btnQuit:GodCampFuncBtn;
      
      private var m_btnDismiss:GodCampFuncBtn;
      
      private var m_pageControl:CommonPageControl;
      
      private var m_btnApplyList:GodCampFuncBtn;
      
      private var m_memberVec:Vector.<GodCampMemberItemUISimple>;
      
      private var m_isCount:Boolean = false;
      
      public function UnitedNationInCamp(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnApplyList = new GodCampFuncBtn(m_content["fla_btnApplyList"],111,m_parentPanel);
         m_pageControl = new CommonPageControl(m_content,m_parentPanel,0);
         m_memberVec = new Vector.<GodCampMemberItemUISimple>();
         _loc1_ = 1;
         while(_loc1_ <= 11)
         {
            m_memberVec.push(new GodCampMemberItemUISimple(m_content["fla_mcMember" + _loc1_],m_parentPanel,_loc1_));
            m_pageControl.pushPageItem(m_memberVec[_loc1_ - 1]);
            _loc1_++;
         }
         m_readyDismiss = m_content["fla_mcWaitQuit"];
         m_noDismiss = m_content["fla_mcRecruit"];
         m_txtCampName = m_content["fla_txtCampName"];
         m_txtCampLv = m_content["fla_txtLv"];
         m_txtCampCount = m_content["fla_txtCount"];
         m_txtFood = m_content["fla_txtFood"];
         m_txtStone = m_content["fla_txtStone"];
         m_txtBarrackStone = m_content["fla_txtBarrackStone"];
         m_btnChangeName = new GodCampFuncBtn(m_content["fla_btnChangeName"],100,m_parentPanel);
         m_btnDonate = new GodCampFuncBtn(m_content["fla_btnDonate"],103,m_parentPanel);
         m_btnBuy = m_content["fla_btnBuy"];
         m_btnBuy.visible = false;
         m_btnBuy.addEventListener("click",onBuyClick);
         m_txtDismissDeadLine = m_readyDismiss["fla_txtDismissCountDown"];
         m_btnRecover = new GodCampFuncBtn(m_readyDismiss["fla_btnRecover"],16,m_parentPanel);
         m_btnRecruit = new GodCampFuncBtn(m_noDismiss["fla_btnRecruit"],102,m_parentPanel);
         m_btnQuit = new GodCampFuncBtn(m_noDismiss["fla_btnQuit"],14,m_parentPanel);
         m_btnDismiss = new GodCampFuncBtn(m_noDismiss["fla_btnDismiss"],15,m_parentPanel);
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         ShopControl.getInstance().openBuyAndUseWindowByMallId(1027,true);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc1_:GodCampBuildingData = GodCampControl.getInstance().godCampFuncData;
         m_pageControl.dataLength = _loc1_.memberPlayerVec.length;
         m_pageControl.abs_update();
         m_txtBarrackStone.text = _loc1_.getRes(36).toString();
         m_txtFood.text = _loc1_.getRes(34).toString();
         m_txtStone.text = _loc1_.getRes(33).toString();
         m_txtCampCount.text = _loc1_.memberPlayerVec.length.toString();
         m_txtCampLv.text = _loc1_.level.toString();
         m_txtCampName.text = _loc1_.godCampName;
         if(_loc1_.dismissTime != 0 && _loc1_.myMemberData.memberType == 1)
         {
            m_noDismiss.visible = false;
            m_readyDismiss.visible = true;
            if(m_isCount == false)
            {
               TimeManage.getInstance().add(1000,updateDeadLine);
               m_isCount = true;
            }
         }
         else
         {
            m_readyDismiss.visible = false;
            m_noDismiss.visible = true;
            TimeManage.getInstance().remove(updateDeadLine);
            m_isCount = false;
         }
         m_btnApplyList.abs_update();
         m_btnChangeName.abs_update();
         m_btnRecruit.abs_update();
         m_btnQuit.abs_update();
         m_btnDismiss.abs_update();
         m_btnRecover.abs_update();
      }
      
      private function updateDeadLine() : void
      {
         var _loc1_:GodCampBuildingData = GodCampControl.getInstance().godCampFuncData;
         var _loc2_:int = _loc1_.dismissTime - DateManage.getInstance().getTime().getTime() / 1000;
         if(_loc1_.dismissTime > 0 && _loc2_ <= 0)
         {
            GodCampControl.getInstance().closeAllPanel();
            PromptControl.getInstance().autoDestroyText("你的神军营即将解散");
            GodCampSend.request_dismiss_barracks();
            TimeManage.getInstance().remove(updateDeadLine);
            m_isCount = false;
         }
         m_txtDismissDeadLine.text = CommonUtils.getChangeTimeFormat(_loc2_,2);
      }
   }
}

