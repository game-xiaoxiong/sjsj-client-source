package func.barracks.godCamp.ui
{
   import data.GameData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import func.barracks.data.GodCampMemberData;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import render.role.PlayerFashion;
   import ui.commonComponent.CommonSubUI;
   import ui.options.OptionsControl;
   import uiComponent.tip.F_itemTip;
   import wx.core.UIComponent;
   
   public class GodCampMemberItemUI extends CommonSubUI
   {
      
      private var m_txtName:TextField;
      
      private var m_txtMaxLevel:TextField;
      
      private var m_txtOffLine:TextField;
      
      private var m_mcLineStatus:MovieClip;
      
      private var m_mcPos:MovieClip;
      
      private var m_btnFriend:GodCampFuncBtn;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_lineItemTip:F_itemTip;
      
      private var m_txtFormat:TextFormat;
      
      private var m_data:GodCampMemberData;
      
      public function GodCampMemberItemUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtMaxLevel = m_content["fla_txtLevel"];
         m_txtName = m_content["fla_txtName"];
         m_txtOffLine = m_content["fla_txtOffLine"];
         m_txtName.autoSize = "left";
         m_mcLineStatus = m_content["fla_mcLineStatus"];
         m_mcPos = m_content["fla_mcPos"];
         m_btnFriend = new GodCampFuncBtn(m_content["fla_btnFriend"],7,m_parentPanel);
         m_playerFashion = new PlayerFashion();
         m_playerFashion.setNationIconVisible(false);
         m_content["fla_mcLittleHead"]["fla_mcPlayerHeadHolder"].addChild(m_playerFashion);
         m_mcPos.gotoAndStop(4);
         m_mcLineStatus.gotoAndStop(2);
         m_lineItemTip = new F_itemTip(m_content["fla_mcLineStatus"]);
         m_txtFormat = m_txtName.defaultTextFormat;
         m_txtFormat.underline = true;
         m_txtName.defaultTextFormat = m_txtFormat;
         m_txtMaxLevel.text = "";
         m_txtName.text = "";
         m_txtOffLine.text = "";
         m_playerFashion.reset(null);
         m_btnFriend.visible = false;
         m_mcLineStatus.visible = false;
         m_mcPos.visible = false;
         m_data = null;
         m_txtName.addEventListener("click",onClickText);
      }
      
      private function onClickText(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(m_data)
         {
            OptionsControl.getInstance().showList(11,m_data.playerData);
         }
      }
      
      override public function abs_update() : void
      {
         var _loc2_:GodCampMemberData = null;
         super.abs_update();
         var _loc1_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         if(m_cfgIndex - 1 >= _loc1_.memberPlayerVec.length)
         {
            m_txtMaxLevel.text = "";
            m_txtName.text = "";
            m_playerFashion.reset(null);
            m_btnFriend.visible = false;
            m_mcLineStatus.visible = false;
            m_mcPos.visible = false;
            m_data = null;
         }
         else
         {
            m_btnFriend.visible = false;
            m_mcLineStatus.visible = true;
            m_mcPos.visible = true;
            m_content.visible = true;
            _loc2_ = _loc1_.memberPlayerVec[m_cfgIndex - 1];
            m_txtMaxLevel.text = "Lv." + _loc2_.dataDic[3].toString();
            if(_loc2_.playerData.name == null)
            {
               m_txtName.text = "此人不存在";
               return;
            }
            m_data = _loc2_;
            if(m_data.playerData.id != GameData.me.id)
            {
               m_txtName.htmlText = "<u><a href=\'event:clickMember\'>" + _loc2_.playerData.name + "</a></u>";
            }
            else
            {
               m_txtName.htmlText = _loc2_.playerData.name;
            }
            m_playerFashion.reset(_loc2_.playerData);
            if(_loc2_.memberType != 0)
            {
               m_mcPos.gotoAndStop(_loc2_.memberType);
            }
            if(_loc2_.lineStatus == 0)
            {
               m_mcLineStatus.gotoAndStop(2);
               m_lineItemTip.tipContent = "";
            }
            else
            {
               m_mcLineStatus.gotoAndStop(1);
               m_lineItemTip.tipContent = _loc2_.lineStatus + "线";
            }
            if(_loc2_.offLineDay <= 3)
            {
               m_txtOffLine.text = "";
            }
            else
            {
               if(_loc2_.offLineDay >= 30)
               {
                  _loc2_.offLineDay = 30;
               }
               m_txtOffLine.text = "离线" + _loc2_.offLineDay + "天";
            }
         }
      }
   }
}

