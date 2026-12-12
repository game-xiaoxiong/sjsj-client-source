package func.traveler.wash
{
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.traveler.TravelerControll;
   import net.protocol.traveler.TravelerSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.grid.F_absGrid;
   import uiComponent.group.F_numGroup;
   import uiComponent.text.F_label;
   
   public class TravelerWashItem
   {
      
      private var m_content:MovieClip;
      
      private var m_AttrItems:Vector.<TravelerAttrListItem>;
      
      private var m_skillItems:Vector.<TravelerSkillListItem>;
      
      private var m_washBtn:SimpleButton;
      
      private var m_txtNum:F_label;
      
      private var m_txtLockNum:F_label;
      
      private var m_need:int = 1;
      
      private var m_lastNeed:int = 1;
      
      private var m_needBuyLock:Boolean;
      
      private var m_needBuy:Boolean;
      
      private var m_combatEff:F_numGroup;
      
      private var m_mcTips:MovieClip;
      
      private var m_mcData:MovieClip;
      
      private var m_txtSkill:F_label;
      
      private var m_checkBoxList:F_checkBoxGroup;
      
      public function TravelerWashItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc3_:int = 0;
         m_mcTips = m_content["fla_mcTips"] as MovieClip;
         m_mcData = m_content["fla_mcData"] as MovieClip;
         m_AttrItems = new Vector.<TravelerAttrListItem>();
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            m_AttrItems.push(new TravelerAttrListItem(m_mcData["fla_attrProgress" + _loc3_] as MovieClip,_loc3_,true));
            _loc3_++;
         }
         m_txtNum = new F_label(m_content["fla_numTxt"] as TextField);
         m_washBtn = m_content["fla_washBtn"] as SimpleButton;
         m_washBtn.addEventListener("click",onWashClick);
         var _loc2_:F_absGrid = new F_absGrid(1,m_content["fla_item"]);
         _loc2_.addOrUpdateIconByPropId(12212);
         m_txtSkill = new F_label(m_mcData["fla_skillTxt"] as TextField);
         var _loc1_:F_absGrid = new F_absGrid(1,m_content["fla_lockItem"]);
         _loc1_.addOrUpdateIconByPropId(12214);
         m_txtLockNum = new F_label(m_content["fla_numLockTxt"] as TextField);
      }
      
      private function onWashClick(param1:MouseEvent) : void
      {
         if(TravelerControll.instance.washWait)
         {
            PromptControl.getInstance().autoDestroyText("点击太频繁了");
            return;
         }
         if(m_needBuy)
         {
            PromptControl.getInstance().autoDestroyText("洗炼珠数量不足");
         }
         else
         {
            if(m_needBuyLock)
            {
               PromptControl.getInstance().autoDestroyText("黄泉锁数量不足");
               return;
            }
            TravelerSend.sendTravelerWash(1,TravelerControll.instance.lockAttrList);
            TravelerControll.instance.washWait = true;
         }
      }
      
      private function compare(param1:Array, param2:Array) : int
      {
         if(param2[1] < 10000 && param1[1] < 10000)
         {
            return param2[0] - param1[0];
         }
         return param2[1] - param1[1];
      }
      
      public function refresh() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:String = "";
         var _loc4_:Boolean = TravelerControll.instance.checkCanSaveWash();
         m_mcTips.visible = !_loc4_;
         m_mcData.visible = _loc4_;
         if(_loc4_)
         {
            _loc1_ = TravelerControll.instance.washAttrList;
            _loc2_ = TravelerControll.instance.washSkillList;
            _loc1_.sort(compare);
            _loc2_.sort(compare);
            _loc5_ = 1;
            while(_loc5_ <= 3)
            {
               if(_loc1_[_loc5_ - 1])
               {
                  m_AttrItems[_loc5_ - 1].resetData(_loc1_[_loc5_ - 1][0],_loc1_[_loc5_ - 1][1]);
               }
               if(_loc2_[_loc5_ - 1])
               {
                  if(_loc2_[_loc5_ - 1][1] > 0)
                  {
                     _loc3_ = _loc3_ + TravelerControll.instance.getSkillDesc(_loc2_[_loc5_ - 1][0],_loc2_[_loc5_ - 1][1]) + "\n";
                  }
               }
               _loc5_++;
            }
            m_txtSkill.text = _loc3_;
         }
         onItemUpdate(null);
      }
      
      public function onItemUpdate(param1:LocalEvent) : void
      {
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc6_:int = DataBackpackControl.getInstance().getCountBySubType(12212);
         var _loc2_:int = TravelerControll.instance.washCount + 1;
         if(_loc2_ > 250)
         {
            _loc2_ = 250;
         }
         var _loc4_:XML = TravelerControll.instance.getCostCfg(TravelerControll.instance.washProp,_loc2_);
         var _loc3_:Array = TravelerControll.instance.extractToNumberArr(String(_loc4_.@Cost).split(","));
         m_need = _loc3_[1];
         if(TravelerControll.instance.wash)
         {
            if(m_need > m_lastNeed)
            {
               _loc5_ = new PromptMsgCanCallBack("您的行者能力获得了突破，需要消耗更多的黄泉洗炼珠进行洗炼。","提示",3);
               _loc5_.yesLabel = "确定";
               PromptWindowControl.getInstance().prompt(_loc5_);
            }
         }
         m_lastNeed = m_need;
         m_needBuy = true;
         if(_loc6_ < m_need)
         {
            m_txtNum.htmlText = "<font color=\'#ff0000\'>" + _loc6_ + "/" + m_need + "</font>";
         }
         else
         {
            m_needBuy = false;
            m_txtNum.htmlText = "<font color=\'#00ff00\'>" + _loc6_ + "/" + m_need + "</font>";
         }
         refreshLockCount();
      }
      
      private function onWashUpdate(param1:LocalEvent) : void
      {
         refresh();
      }
      
      public function refreshLockCount() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = DataBackpackControl.getInstance().getCountBySubType(12214);
         var _loc1_:int = TravelerControll.instance.washCount + 1;
         if(_loc1_ > 250)
         {
            _loc1_ = 250;
         }
         var _loc3_:XML = TravelerControll.instance.getCostCfg(TravelerControll.instance.washProp,_loc1_);
         var _loc8_:Array = TravelerControll.instance.extractToNumberArr(String(_loc3_.@LockCost).split(","));
         var _loc9_:Array = TravelerControll.instance.lockAttrList;
         var _loc2_:int = 1;
         var _loc6_:int = 0;
         var _loc7_:int = 1;
         _loc4_ = 0;
         while(_loc4_ < _loc9_.length)
         {
            if(_loc9_[_loc4_] > 0)
            {
               _loc6_ = int(_loc8_[_loc7_]);
               _loc7_++;
            }
            _loc4_++;
         }
         m_needBuyLock = true;
         if(_loc5_ < _loc6_)
         {
            m_txtLockNum.htmlText = "<font color=\'#ff0000\'>" + _loc5_ + "/" + _loc6_ + "</font>";
         }
         else
         {
            m_needBuyLock = false;
            m_txtLockNum.htmlText = "<font color=\'#00ff00\'>" + _loc5_ + "/" + _loc6_ + "</font>";
         }
      }
      
      public function addAllEventListener() : void
      {
      }
      
      public function removeAllEventListener() : void
      {
      }
   }
}

