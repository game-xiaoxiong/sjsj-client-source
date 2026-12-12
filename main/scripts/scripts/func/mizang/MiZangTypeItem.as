package func.mizang
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.mall.MallSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   
   public class MiZangTypeItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcLock:MovieClip;
      
      private var m_txtPrice:TextField;
      
      private var m_mcUnlcok:MovieClip;
      
      private var m_mcState:MovieClip;
      
      private var m_isBuy1:int;
      
      private var m_isBuy2:int;
      
      private var m_btnReset:SimpleButton;
      
      private var m_mcReset:MovieClip;
      
      private var m_itemId:int = 1;
      
      private var m_itemName:String = "";
      
      public function MiZangTypeItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcLock = m_content["fla_mcLock"];
         m_mcLock.visible = m_index != 1;
         m_txtPrice = m_mcLock["fla_txtPrice"];
         m_mcUnlcok = m_content["fla_mcUnlock"];
         m_mcUnlcok.visible = false;
         m_mcState = m_content["fla_mcState"];
         if(m_index != 1)
         {
            m_mcState.gotoAndStop(1);
            m_btnReset = m_content["fla_btnReset"];
            m_btnReset.addEventListener("click",onReset);
            m_btnReset.visible = false;
            m_mcReset = m_content["fla_mcReset"];
            m_mcReset.visible = false;
         }
         else
         {
            m_mcState.gotoAndStop(2);
         }
         m_content.addEventListener("click",onBuy);
      }
      
      private function onReset(param1:MouseEvent) : void
      {
         var _buyState1:int;
         var _buyState2:int;
         var _mallData:MallData;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var event:MouseEvent = param1;
         var confirmClickReset:* = function():void
         {
            MallSend.buyItem(0,_mallData.index,1);
         };
         if(m_index == 1)
         {
            return;
         }
         _buyState1 = MiZangControl.getInstance().m_isBuy1;
         if(m_index == 2 && _buyState1 == 2)
         {
            return;
         }
         _buyState2 = MiZangControl.getInstance().m_isBuy2;
         if(m_index == 3 && _buyState2 == 2)
         {
            return;
         }
         if(m_index == 3 && _buyState2 != 2 && _buyState1 != 2)
         {
            PromptControl.getInstance().autoDestroyText("请先重置璇玑宝库礼包");
            return;
         }
         _mallData = MallDataControl.getInstance().getMallDataByIndex(m_itemId);
         _str = "是否花费" + _mallData.price + "元宝购买<font color=\'#FF0000\'>" + _mallData.prop.name + "</font>以重置<font color=\'#FF0000\'>" + m_itemName + "</font>？";
         _prompt = new PromptMsgCanCallBack(_str,"系统提示",4,confirmClickReset);
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _buyState1:int;
         var _buyState2:int;
         var _mallData:MallData;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var event:MouseEvent = param1;
         var confirmClickCancel:* = function():void
         {
            MallSend.buyItem(0,_mallData.index,1);
         };
         if(m_index == 1)
         {
            return;
         }
         _buyState1 = MiZangControl.getInstance().m_isBuy1;
         if(m_index == 2 && _buyState1 >= 1)
         {
            return;
         }
         _buyState2 = MiZangControl.getInstance().m_isBuy2;
         if(m_index == 3 && _buyState2 >= 1)
         {
            return;
         }
         if(m_index == 3 && _buyState2 == 0 && _buyState1 == 0)
         {
            PromptControl.getInstance().autoDestroyText("请先开通璇玑宝库礼包");
            return;
         }
         _mallData = MallDataControl.getInstance().getMallDataByIndex(m_itemId);
         _str = "是否花费" + _mallData.price + "元宝购买<font color=\'#FF0000\'>" + _mallData.prop.name + "</font>以解锁<font color=\'#FF0000\'>" + m_itemName + "</font>？";
         _prompt = new PromptMsgCanCallBack(_str,"系统提示",4,confirmClickCancel);
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      public function update() : void
      {
         var _loc1_:MallData = null;
         m_isBuy1 = MiZangControl.getInstance().m_isBuy1;
         m_isBuy2 = MiZangControl.getInstance().m_isBuy2;
         m_content.buttonMode = false;
         if(m_index != 1)
         {
            m_mcState.gotoAndStop(1);
            if(m_index == 2)
            {
               m_itemId = 1620;
               m_itemName = "璇玑宝库";
               if(m_isBuy1)
               {
                  m_mcState.gotoAndStop(2);
               }
               m_mcLock.visible = m_isBuy1 == 0;
               m_mcUnlcok.visible = m_isBuy1 == 1;
               m_content.buttonMode = m_isBuy1 != 1;
               m_btnReset.visible = m_isBuy1 == 1 && this.ifGetAllReward(2);
               m_mcReset.visible = m_isBuy1 == 2;
            }
            if(m_index == 3)
            {
               m_itemId = 1621;
               m_itemName = "乾坤秘藏";
               if(m_isBuy2)
               {
                  m_mcState.gotoAndStop(2);
               }
               m_mcLock.visible = m_isBuy2 == 0;
               m_mcUnlcok.visible = m_isBuy2 == 1;
               m_content.buttonMode = m_isBuy2 != 1;
               m_btnReset.visible = m_isBuy2 == 1 && this.ifGetAllReward(3);
               m_mcReset.visible = m_isBuy2 == 2;
            }
            _loc1_ = MallDataControl.getInstance().getMallDataByIndex(m_itemId);
            m_txtPrice.text = _loc1_.price;
         }
      }
      
      private function ifGetAllReward(param1:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:Array = MiZangControl.getInstance().m_rewardList;
         var _loc3_:int = 0;
         if(_loc2_.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_][0] == param1 && _loc2_[_loc4_][2] == 1)
               {
                  _loc3_ += 1;
               }
               _loc4_++;
            }
         }
         return _loc3_ >= 7;
      }
   }
}

