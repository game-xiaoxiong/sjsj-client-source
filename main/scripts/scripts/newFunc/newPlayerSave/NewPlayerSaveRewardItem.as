package newFunc.newPlayerSave
{
   import common.php_interface.PayJs;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class NewPlayerSaveRewardItem extends CommonSubUI
   {
      
      private static const ITEM_COUNT:int = 4;
      
      private var m_mcGridVec:Vector.<F_absGrid>;
      
      private var m_btnGet:F_button;
      
      private var m_mcHasGet:MovieClip;
      
      private var m_txtCondition:TextField;
      
      private var m_btnGo:SimpleButton;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,20,20,6,1,true)];
      
      private var m_uiIndex:int;
      
      private var m_reward:Object;
      
      private var m_reawardType:int;
      
      public function NewPlayerSaveRewardItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int, param4:int)
      {
         super(param1,param2,param3);
         m_uiIndex = param3;
         m_reawardType = param4;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_txtCondition = m_content["fla_txtCondition"];
         m_mcGridVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            if(m_content["fla_mcGrid" + (_loc1_ + 1)])
            {
               m_mcGridVec.push(new F_absGrid(_loc1_ + 1,m_content["fla_mcGrid" + (_loc1_ + 1)] as MovieClip));
            }
            _loc1_++;
         }
         m_btnGet = new F_button(m_content["fla_btnGet"] as SimpleButton);
         m_btnGet.addEventListener("click",onClick);
         m_mcHasGet = m_content["fla_mcHasGet"] as MovieClip;
         m_btnGet.visible = true;
         m_mcHasGet.visible = false;
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(m_reawardType == 2)
         {
            m_content.filters = filter;
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(m_reawardType == 2)
         {
            m_content.filters = [];
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         switch(m_reawardType - 1)
         {
            case 0:
               NewPlayerSaveSend.requestReward(1,m_uiIndex);
               break;
            case 1:
               _loc4_ = NewPlayerSaveControl.getInstance().checkLoginMin(m_uiIndex);
               _loc2_ = NewPlayerSaveControl.getInstance().m_loginDay;
               NewPlayerSaveSend.requestReward(2,_loc4_);
               break;
            case 2:
               _loc3_ = NewPlayerSaveControl.getInstance().checkChargeType(int(43 + m_uiIndex));
               NewPlayerSaveSend.requestReward(6,_loc3_);
         }
      }
      
      public function update() : void
      {
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc2_:Number = NaN;
         var _loc10_:Number = NaN;
         _loc11_ = 0;
         var _loc5_:int = 0;
         switch(m_reawardType - 1)
         {
            case 0:
               m_reward = NewPlayerSaveControl.getInstance().getRewardCFG1(m_uiIndex);
               break;
            case 1:
               _loc11_ = NewPlayerSaveControl.getInstance().checkLoginMin(m_uiIndex);
               _loc3_ = NewPlayerSaveControl.getInstance().m_activityDay;
               if(_loc3_ % 2 == 0)
               {
                  m_reward = NewPlayerSaveControl.getInstance().getRewardCFG2(_loc11_,2);
               }
               else
               {
                  m_reward = NewPlayerSaveControl.getInstance().getRewardCFG2(_loc11_,1);
               }
               break;
            case 2:
               m_reward = NewPlayerSaveControl.getInstance().getRewardCFG6(int(43 + m_uiIndex));
         }
         if(m_reward == null)
         {
            return;
         }
         var _loc9_:Array = CommonUtils.readRewardArrFromXML(m_reward["RewardList"]);
         var _loc1_:Vector.<PropBaseData> = StringUtil.readRewardVecFromXML(m_reward["RewardList"]);
         var _loc6_:String = m_reward["Cond"];
         var _loc4_:String = m_reward["Index"];
         _loc7_ = 0;
         while(_loc7_ < 4)
         {
            _loc8_ = _loc9_[_loc7_];
            if(_loc8_ != null)
            {
               m_mcGridVec[_loc7_].addOrUpdateIcon(_loc1_[_loc7_]);
               m_mcGridVec[_loc7_].visible = true;
            }
            else
            {
               m_mcGridVec[_loc7_].visible = false;
            }
            _loc7_++;
         }
         switch(m_reawardType - 1)
         {
            case 0:
               m_txtCondition.text = StringUtil.format("第{0}天",_loc6_);
               if(NewPlayerSaveControl.getInstance().m_signDay >= m_uiIndex)
               {
                  m_btnGet.visible = !NewPlayerSaveControl.getInstance().signList[m_uiIndex];
                  m_btnGet.addGrey(false);
               }
               else
               {
                  m_btnGet.visible = true;
                  m_btnGet.addGrey(true);
               }
               m_mcHasGet.visible = NewPlayerSaveControl.getInstance().signList[m_uiIndex];
               break;
            case 1:
               _loc2_ = NewPlayerSaveControl.getInstance().m_loginTime;
               _loc10_ = NewPlayerSaveControl.getInstance().checkLoginSec(m_uiIndex);
               _loc11_ = NewPlayerSaveControl.getInstance().checkLoginMin(m_uiIndex);
               if(_loc2_ >= _loc10_)
               {
                  m_btnGet.visible = !NewPlayerSaveControl.getInstance().loginList[_loc11_];
                  if(NewPlayerSaveControl.getInstance().loginList[_loc11_])
                  {
                     m_btnGet.addGrey(true);
                  }
                  else
                  {
                     m_btnGet.addGrey(false);
                  }
               }
               else
               {
                  m_btnGet.visible = true;
                  m_btnGet.addGrey(true);
               }
               if(NewPlayerSaveControl.getInstance().m_loginDay > 7)
               {
                  m_btnGet.visible = true;
                  m_btnGet.addGrey(true);
                  m_mcHasGet.visible = false;
               }
               else
               {
                  m_mcHasGet.visible = NewPlayerSaveControl.getInstance().loginList[_loc11_];
               }
               break;
            case 2:
               m_btnGo = m_content["fla_btnGo"];
               m_btnGo.addEventListener("click",onGo);
               m_txtCondition.text = StringUtil.format("累充{0}元宝",_loc6_);
               _loc5_ = NewPlayerSaveControl.getInstance().checkChargeType(int(43 + m_uiIndex));
               if(NewPlayerSaveControl.getInstance().m_chargeGold >= _loc5_)
               {
                  m_btnGet.visible = !NewPlayerSaveControl.getInstance().chargeList[_loc5_];
                  m_btnGo.visible = false;
               }
               else
               {
                  m_btnGet.visible = false;
                  m_btnGo.visible = true;
               }
               m_mcHasGet.visible = NewPlayerSaveControl.getInstance().chargeList[_loc5_];
         }
      }
   }
}

