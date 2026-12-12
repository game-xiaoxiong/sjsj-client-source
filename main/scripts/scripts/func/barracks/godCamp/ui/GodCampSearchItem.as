package func.barracks.godCamp.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import func.barracks.data.GodCampConfigData;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampRecommendItem;
   import func.kingdom.data.KingdomDataControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class GodCampSearchItem extends CommonSubUI
   {
      
      private var m_txtCampName:TextField;
      
      private var m_txtLevel:TextField;
      
      private var m_txtMember:TextField;
      
      private var m_txtCommander:TextField;
      
      private var m_btnJoin:GodCampFuncBtn;
      
      private var m_btnCancel:GodCampFuncBtn;
      
      private var m_btnApplyEd:SimpleButton;
      
      private var m_itemTip:F_itemTip;
      
      public function GodCampSearchItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtCampName = m_content["fla_txtCampName"];
         m_txtCommander = m_content["fla_txtCommander"];
         m_btnApplyEd = m_content["fla_btnApplyed"];
         m_txtLevel = m_content["fla_txtLevel"];
         m_txtMember = m_content["fla_txtMember"];
         m_btnJoin = new GodCampFuncBtn(m_content["fla_btnJion"],18,m_parentPanel);
         m_btnCancel = new GodCampFuncBtn(m_content["fla_btnCancel"],51,m_parentPanel);
         m_itemTip = new F_itemTip(m_content as MovieClip);
      }
      
      private function checkName(param1:String, param2:TextField) : void
      {
         if(StringUtil.getMaskWord().IsKeyWord(param1) == 1)
         {
            param2.text = CommonUtils.getBadDefaultName();
         }
      }
      
      override public function abs_update() : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:GodCampRecommendItem = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         super.abs_update();
         var _loc1_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         var _loc4_:int = (m_parentPanel as GodCampBasePanel).refreshType;
         m_btnApplyEd.visible = false;
         m_btnCancel.visible = false;
         m_btnJoin.visible = false;
         switch(_loc4_ - 10)
         {
            case 0:
               m_btnJoin.visible = true;
               if(m_cfgIndex - 1 < _loc1_.recommendItemVec.length)
               {
                  _loc5_ = _loc1_.recommendItemVec[m_cfgIndex - 1];
                  m_content.visible = true;
                  m_txtCampName.text = _loc5_.barrackName;
                  m_txtCommander.text = _loc5_.generalName;
                  m_txtLevel.text = "Lv." + _loc5_.barrackLv.toString();
                  if(_loc5_.barrackId == 0)
                  {
                     return;
                  }
                  _loc2_ = GodCampConfigData.getInstance().getPosCountByLevel(_loc5_.barrackLv).total;
                  m_txtMember.text = _loc1_.recommendItemVec[m_cfgIndex - 1].soliderCount.toString() + "/" + _loc2_;
                  m_btnJoin.updateParamArr(_loc1_.recommendItemVec[m_cfgIndex - 1].barrackId);
                  _loc3_ = 0;
                  while(_loc3_ < _loc1_.applicantGodCampIdArr.length)
                  {
                     if(_loc1_.applicantGodCampIdArr[_loc3_]["id"] == _loc5_.barrackId)
                     {
                        m_btnJoin.visible = false;
                        m_btnApplyEd.visible = true;
                        m_btnApplyEd.enabled = false;
                        m_btnApplyEd.filters = ColorTool.FILTER_GREY_COLOR;
                        break;
                     }
                     _loc3_++;
                  }
                  m_itemTip.tipContent = _loc1_.recommendItemVec[m_cfgIndex - 1].externalNotice;
                  break;
               }
               m_content.visible = false;
               break;
            case 1:
               m_btnJoin.visible = true;
               if(m_cfgIndex - 1 < 1)
               {
                  m_content.visible = true;
                  m_txtCampName.text = _loc1_.currentSearchItem.barrackName;
                  m_txtCommander.text = _loc1_.currentSearchItem.generalName;
                  checkName(_loc1_.currentSearchItem.barrackName,m_txtCampName);
                  checkName(_loc1_.currentSearchItem.generalName,m_txtCommander);
                  m_txtLevel.text = _loc1_.currentSearchItem.barrackLv.toString();
                  m_txtMember.text = _loc1_.currentSearchItem.soliderCount.toString();
                  m_btnJoin.updateParamArr(_loc1_.currentSearchItem.barrackId);
                  _loc7_ = 0;
                  while(_loc7_ < _loc1_.applicantGodCampIdArr.length)
                  {
                     if(_loc1_.applicantGodCampIdArr[_loc7_]["id"] == _loc1_.currentSearchItem.barrackId)
                     {
                        m_btnJoin.visible = false;
                        m_btnApplyEd.visible = true;
                        m_btnApplyEd.enabled = false;
                        m_btnApplyEd.filters = ColorTool.FILTER_GREY_COLOR;
                        break;
                     }
                     _loc7_++;
                  }
                  m_itemTip.tipContent = _loc1_.currentSearchItem.externalNotice;
               }
               else
               {
                  m_content.visible = false;
               }
               break;
            case 2:
               m_btnCancel.visible = true;
               if(m_cfgIndex - 1 < _loc1_.applicantGodCampIdArr.length)
               {
                  m_content.visible = true;
                  m_txtCampName.text = _loc1_.applicantGodCampIdArr[m_cfgIndex - 1]["name"];
                  checkName(m_txtCampName.text,m_txtCampName);
                  m_txtCommander.text = "--";
                  m_txtLevel.text = "--";
                  m_txtMember.text = "--";
                  m_btnCancel.updateParamArr(_loc1_.applicantGodCampIdArr[m_cfgIndex - 1]["id"],1);
                  m_itemTip.tipContent = "";
               }
               else
               {
                  m_content.visible = false;
               }
         }
      }
   }
}

