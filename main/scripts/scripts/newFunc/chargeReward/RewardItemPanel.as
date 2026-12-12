package newFunc.chargeReward
{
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
   
   public class RewardItemPanel extends CommonSubUI
   {
      
      private static const ITEM_COUNT:int = 4;
      
      private var m_mcGridVec:Vector.<F_absGrid>;
      
      private var m_btnGet:F_button;
      
      private var m_mcHasGet:MovieClip;
      
      private var m_txtCondition:TextField;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,20,20,6,1,true)];
      
      private var m_uiIndex:int;
      
      private var m_reward:Object;
      
      private var m_rewardList:Array;
      
      private var m_type:int;
      
      public function RewardItemPanel(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_uiIndex = param3;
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
         m_btnGet.addGrey(true);
         m_mcHasGet.visible = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         ChargeRewardSend.requestGetRewardData(m_uiIndex + 6 * m_type);
      }
      
      public function update() : void
      {
         var _loc5_:Array = null;
         var _loc1_:String = null;
         var _loc2_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc3_:int = 0;
         _loc2_ = 0;
         if(!m_content)
         {
            return;
         }
         m_reward = ChargeRewardControl.getInstance().getRewardCFG(m_uiIndex);
         m_rewardList = ChargeRewardControl.getInstance().m_rewardList;
         m_type = ChargeRewardControl.getInstance().replayType;
         if(m_reward != null)
         {
            _loc5_ = CommonUtils.readRewardArrFromXML(m_reward["RewardList"]);
            _loc1_ = m_reward["Charge"];
            _loc2_ = 0;
            while(_loc2_ < 4)
            {
               _loc4_ = _loc5_[_loc2_];
               if(_loc4_ != null)
               {
                  m_mcGridVec[_loc2_].addOrUpdateIcon(_loc4_);
                  m_mcGridVec[_loc2_].visible = true;
               }
               else
               {
                  m_mcGridVec[_loc2_].visible = false;
               }
               _loc2_++;
            }
            m_txtCondition.text = StringUtil.format("累计充值达到{0}元宝",_loc1_);
            _loc3_ = 0;
            if(m_rewardList != null)
            {
               _loc2_ = 0;
               while(_loc2_ < m_rewardList.length)
               {
                  if(m_rewardList[_loc2_] == m_uiIndex + 6 * m_type)
                  {
                     _loc3_ = 1;
                  }
                  _loc2_++;
               }
               if(ChargeRewardControl.getInstance().m_chargeGold >= _loc1_)
               {
                  m_btnGet.addGrey(false);
                  m_btnGet.visible = !_loc3_;
                  m_mcHasGet.visible = _loc3_;
               }
               else
               {
                  m_btnGet.addGrey(true);
                  m_btnGet.visible = true;
                  m_mcHasGet.visible = false;
               }
            }
            else
            {
               m_btnGet.visible = false;
               m_mcHasGet.visible = false;
            }
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

