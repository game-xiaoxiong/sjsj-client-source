package func.nation
{
   import control.ui.SocialControl;
   import data.GameData;
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import func.barracks.data.GodCampConfigData;
   import func.barracks.data.GodCampMemberData;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.ui.GodCampFuncBtn;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import wx.core.UIComponent;
   
   public class GodCampMemberItemUISimple extends CommonSubUI
   {
      
      private var m_txtName:TextField;
      
      private var m_txtMaxLevel:TextField;
      
      private var m_txtPos:TextField;
      
      private var m_txtDonate:TextField;
      
      private var m_txtLine:TextField;
      
      private var m_btnTick:GodCampFuncBtn;
      
      private var m_btnFriend:GodCampFuncBtn;
      
      private var m_btnPos:GodCampFuncBtn;
      
      public function GodCampMemberItemUISimple(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtName = m_content["fla_txtName"];
         m_txtMaxLevel = m_content["fla_txtLv"];
         m_txtPos = m_content["fla_txtPos"];
         m_txtDonate = m_content["fla_txtDonate"];
         m_txtLine = m_content["fla_txtLine"];
         m_btnTick = new GodCampFuncBtn(m_content["fla_btnTick"],6,m_parentPanel);
         m_btnFriend = new GodCampFuncBtn(m_content["fla_btnFriend"],7,m_parentPanel);
         m_btnPos = new GodCampFuncBtn(m_content["fla_btnPos"],112,m_parentPanel);
      }
      
      override public function abs_update() : void
      {
         var _loc4_:GodCampMemberData = null;
         var _loc1_:String = null;
         var _loc3_:String = null;
         super.abs_update();
         var _loc2_:GodCampBuildingData = GodCampControl.getInstance().godCampFuncData;
         if(m_cfgIndex - 1 >= _loc2_.memberPlayerVec.length)
         {
            m_content.visible = false;
         }
         else
         {
            m_content.visible = true;
            _loc4_ = _loc2_.memberPlayerVec[m_cfgIndex - 1];
            if(_loc4_.playerData.name == null)
            {
               m_txtName.text = "此人不存在";
               return;
            }
            if(_loc2_.generalMemberData == null)
            {
               return;
            }
            if(_loc4_.playerData.id == _loc2_.generalMemberData.playerData.id)
            {
               m_btnPos.visible = false;
            }
            m_txtName.text = _loc4_.playerData.name;
            _loc1_ = _loc4_.donateToday > 10000 ? int(_loc4_.donateToday / 10000) + "w" : _loc4_.donateToday.toString();
            _loc3_ = _loc4_.donateValue > 10000 ? int(_loc4_.donateValue / 10000) + "w" : _loc4_.donateValue.toString();
            m_txtDonate.text = _loc1_ + "/" + _loc3_;
            m_txtLine.text = _loc4_.lineStatus == 0 ? "离线" : _loc4_.lineStatus + "线";
            if(_loc4_.memberType <= 0)
            {
               PromptControl.getInstance().debugText("有卧底!!!!!",1);
            }
            else
            {
               m_txtPos.text = GodCampConfigData.POS_NAME_ARR[_loc4_.memberType - 1];
               m_txtPos.textColor = GodCampConfigData.POS_COLOR[_loc4_.memberType - 1];
            }
            m_txtMaxLevel.text = _loc4_.dataDic[3].toString();
            if(_loc4_.playerData.id == GameData.me.id)
            {
               m_btnFriend.visible = false;
               m_btnTick.visible = false;
               m_btnPos.visible = false;
            }
            else
            {
               m_btnPos.updateParamArr(_loc4_.playerData);
               m_btnPos.abs_update();
               m_btnTick.updateParamArr(_loc4_.playerData);
               m_btnTick.abs_update();
               m_btnFriend.updateParamArr(_loc4_.playerData);
               m_btnFriend.abs_update();
            }
            if(SocialControl.getInstance().checkIsFriend(_loc4_.playerData))
            {
               m_btnFriend.visible = false;
            }
         }
      }
   }
}

