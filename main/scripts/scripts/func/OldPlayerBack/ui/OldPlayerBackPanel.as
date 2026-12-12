package func.OldPlayerBack.ui
{
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import func.OldPlayerBack.OldPlayerBackControl;
   import func.OldPlayerBack.data.OldPlayerBackData;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class OldPlayerBackPanel extends CommonWindow
   {
      
      private static const REWARD1:int = 10034;
      
      private static const REWARD2:int = 35;
      
      private var m_txtMyName:F_label;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_txtPlayerName:F_label;
      
      private var m_btnFriend:SimpleButton;
      
      private var m_btnGo:SimpleButton;
      
      private var m_funcData:OldPlayerBackData;
      
      private var m_friendRole:PlayerData;
      
      private var m_ifChooseFriend:Boolean = false;
      
      public function OldPlayerBackPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtMyName = new F_label(m_mainView["fla_txtMyName"]);
         m_grid1 = new F_absGrid(0,m_mainView["fla_grid1"]);
         m_grid2 = new F_absGrid(0,m_mainView["fla_grid2"]);
         m_txtPlayerName = new F_label(m_mainView["fla_txtInviteName"]);
         m_btnFriend = m_mainView["fla_btnFriend"];
         m_btnGo = m_mainView["fla_btnGo"];
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtMyName.text = GameData.me.name;
         var _loc1_:PropBaseData = GameData.g_propList.getProp(10034);
         _loc1_.soulBallLv = 100;
         _loc1_.isShowAttrTip = false;
         m_grid1.addOrUpdateIcon(_loc1_);
         m_grid2.addOrUpdateIconByPropId(35);
         m_txtPlayerName.htmlText = "<font color=\'#CCCCCC\'>点选右边的按钮选择好友</font>";
         m_btnFriend.addEventListener("click",onFriendClick);
         m_btnGo.addEventListener("click",onGoClick);
         m_funcData = OldPlayerBackControl.getInstance().funcData;
      }
      
      private function onGoClick(param1:MouseEvent) : void
      {
         if(m_ifChooseFriend == false)
         {
            PromptControl.getInstance().autoDestroyText("选择好友，你的好友将会得到猫大大赠送的神秘礼品");
            m_txtPlayerName.textField.filters = [new GlowFilter(16711680,1,10,10,3)];
         }
         else if(CommonUtils.checkBagEnoughWithNum(2,0))
         {
            OldPlayerBackControl.getInstance().requestGetReward(m_friendRole.id);
            this.hide();
         }
      }
      
      private function onFriendClick(param1:MouseEvent) : void
      {
         PromptControl.getInstance().debugText("打开好友面板选择好友");
         OldPlayerBackControl.getInstance().openFriendPanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "OldPlayerBack";
         mainViewClass = "OldPlayerBack_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         if(m_funcData.isOldPlayer && m_funcData.isGetBackReward == false)
         {
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      public function chooseRole(param1:PlayerData) : void
      {
         m_ifChooseFriend = true;
         m_txtPlayerName.htmlText = "<font color=\'#ffffff\'>" + param1.name + "</font>";
         m_friendRole = param1;
         m_txtPlayerName.textField.filters = [];
      }
   }
}

