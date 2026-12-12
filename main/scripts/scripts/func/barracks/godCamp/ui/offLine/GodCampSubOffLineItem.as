package func.barracks.godCamp.ui.offLine
{
   import data.GameData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import func.barracks.data.GodCampMemberData;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.ui.GodCampFuncBtn;
   import func.kingdom.data.KingdomDataControl;
   import render.role.PlayerFashion;
   import ui.commonComponent.CommonSubUI;
   import ui.options.OptionsControl;
   import uiComponent.tip.F_itemTip;
   import wx.core.UIComponent;
   
   public class GodCampSubOffLineItem extends CommonSubUI
   {
      
      private var m_txtName:TextField;
      
      private var m_txtMaxLevel:TextField;
      
      private var m_mcLineStatus:MovieClip;
      
      private var m_mcPos:MovieClip;
      
      private var m_btnFriend:GodCampFuncBtn;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_lineItemTip:F_itemTip;
      
      private var m_txtActivityScore:TextField;
      
      private var m_txtRank:TextField;
      
      private var m_txtFormat:TextFormat;
      
      private var m_data:GodCampMemberData;
      
      public function GodCampSubOffLineItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtMaxLevel = m_content["fla_txtLevel"];
         m_txtName = m_content["fla_txtName"];
         m_txtActivityScore = m_content["fla_txtActivitySoce"];
         m_txtRank = m_content["fla_txtRank"];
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
         m_txtActivityScore.text = "";
         m_txtRank.text = "";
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
         var _loc2_:Array = null;
         var _loc5_:GodCampMemberData = null;
         super.abs_update();
         var _loc1_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         var _loc4_:Array = GodCampControl.getInstance().m_ImpeachList;
         if(!_loc4_ || m_cfgIndex - 1 >= _loc4_.length)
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
            _loc2_ = _loc4_[m_cfgIndex - 1];
            for each(var _loc3_:GodCampMemberData in _loc1_.memberPlayerVec)
            {
               if(int(_loc3_.playerData.id) == int(_loc2_[0]))
               {
                  _loc5_ = _loc3_;
                  break;
               }
            }
            m_txtActivityScore.text = "活跃值:" + String(_loc2_[1]);
            m_txtRank.text = "排名:" + String(m_cfgIndex);
            if(!_loc5_)
            {
               m_txtName.text = "此人不存在";
               return;
            }
            m_txtMaxLevel.text = "Lv." + _loc5_.dataDic[3].toString();
            if(_loc5_.playerData.name == null)
            {
               m_txtName.text = "此人不存在";
               return;
            }
            m_data = _loc5_;
            if(m_data.playerData.id != GameData.me.id)
            {
               m_txtName.htmlText = "<u><a href=\'event:clickMember\'>" + _loc5_.playerData.name + "</a></u>";
            }
            else
            {
               m_txtName.htmlText = _loc5_.playerData.name;
            }
            m_playerFashion.reset(_loc5_.playerData);
            if(_loc5_.memberType != 0)
            {
               m_mcPos.gotoAndStop(_loc5_.memberType);
            }
            if(_loc5_.lineStatus == 0)
            {
               m_mcLineStatus.gotoAndStop(2);
               m_lineItemTip.tipContent = "";
            }
            else
            {
               m_mcLineStatus.gotoAndStop(1);
               m_lineItemTip.tipContent = _loc5_.lineStatus + "线";
            }
         }
      }
   }
}

