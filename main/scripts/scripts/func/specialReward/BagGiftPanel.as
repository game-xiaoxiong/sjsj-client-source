package func.specialReward
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import net.protocol.specialReward.Send;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   
   public class BagGiftPanel extends SpecialRewardPanel
   {
      
      private var m_curKey:String;
      
      private var m_itemNum:int;
      
      private var m_itemVec:Vector.<PropBaseData> = new Vector.<PropBaseData>();
      
      public function BagGiftPanel(param1:String)
      {
         super(0);
         m_curKey = param1;
      }
      
      override protected function initName() : void
      {
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc1_:Object = SpecialRewardControl.getInstance().bagGiftData[m_curKey];
         if(_loc1_ == null)
         {
            return;
         }
         m_mainView["fla_textTitle"].text = "礼包";
         m_mainView["fla_textBless"].text = _loc1_["des"];
         m_itemNum = 0;
         _loc6_ = 0;
         while(_loc6_ < 5)
         {
            m_gridVec.push(new F_absGrid(_loc6_ + 1,m_mainView["fla_mcGrid" + (_loc6_ + 1)]));
            _loc6_++;
         }
         m_itemVec = new Vector.<PropBaseData>();
         for(var _loc9_:String in _loc1_)
         {
            if(!(_loc9_ == "key" || _loc9_ == "des"))
            {
               _loc3_ = int(_loc9_);
               _loc4_ = int(_loc1_[_loc9_]);
               _loc8_ = GameData.g_propList.getProp(_loc3_);
               _loc8_.curHeapNum = _loc4_;
               _loc8_.soulBallLv = 1;
               _loc8_.getDefaultSkill();
               m_gridVec[m_itemNum].addOrUpdateIcon(_loc8_);
               m_itemVec.push(_loc8_);
               m_itemNum = m_itemNum + 1;
            }
         }
         _loc6_ = m_itemNum;
         while(_loc6_ < 5)
         {
            m_gridVec[_loc6_].visible = false;
            _loc6_++;
         }
         var _loc5_:Number = 62;
         var _loc7_:Number = 50;
         var _loc2_:Number = _loc7_ / 2 * (5 - m_itemNum);
         _loc6_ = 0;
         while(_loc6_ < m_itemNum)
         {
            m_gridVec[_loc6_].x = _loc5_ + _loc2_ + _loc7_ * _loc6_;
            _loc6_++;
         }
      }
      
      override protected function onRequestReward(param1:MouseEvent) : void
      {
         this.windowClose();
         if(CommonUtils.checkBagEnoughWithPropVec(m_itemVec))
         {
            Send.requestGetBagGift(this.m_curKey);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("请整理背包后，重新登录");
         }
      }
   }
}

