package func.barracks.godCamp.ui
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import func.barracks.data.GodCampConfigData;
   import func.barracks.data.GodCampMemberData;
   import net.protocol.kingdom.KingdomSend;
   import ui.commonComponent.CommonCheckBox;
   import ui.commonComponent.CommonCheckBoxGroup;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class GodCampChangePosPanel extends GodCampBasePanel
   {
      
      private var m_checkPosGroup:CommonCheckBoxGroup;
      
      private var m_txtMemberInfo:F_label;
      
      private var m_btnChangePos:GodCampFuncBtn;
      
      private var m_role:PlayerData;
      
      public function GodCampChangePosPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function set role(param1:PlayerData) : void
      {
         m_role = param1;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc1_:GodCampMemberData = null;
         super.updateWhenShow();
         if(m_role)
         {
            KingdomSend.requestAllData(m_role.id);
            _loc1_ = m_funcData.getMemberData(m_role.id);
            m_txtMemberInfo.text = StringUtil.format("昵称：{0}\n等级：{1}\n职务：{2}\n贡献：{3}",_loc1_.playerData.name,_loc1_.dataDic[3],GodCampConfigData.POS_NAME_ARR[_loc1_.memberType - 1],_loc1_.donateToday + "/" + _loc1_.donateValue);
            m_checkPosGroup.selectIndex(_loc1_.memberType - 1);
            m_btnChangePos.updateParamArr(m_role,m_checkPosGroup);
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_checkPosGroup = new CommonCheckBoxGroup();
         m_checkPosGroup.groupType = 0;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_checkPosGroup.pushCheckBox(new CommonCheckBox(m_mainView["fla_checkBox" + _loc1_]));
            _loc1_++;
         }
         m_txtMemberInfo = new F_label(m_mainView["fla_txtMemberInfo"]);
         m_txtMemberInfo.bold = true;
         m_btnChangePos = new GodCampFuncBtn(m_mainView["fla_btnChangePos"],12,this);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodCamp";
         mainViewClass = "GodCamp_Position_Mc";
      }
   }
}

