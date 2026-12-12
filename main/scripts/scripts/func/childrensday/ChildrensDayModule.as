package func.childrensday
{
   import data.GameData;
   import data.propData.ChatGoods;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotXmlData;
   import func.childrensday.makeZongzi.GPMakeZongziPanel;
   import func.childrensday.river.GetRewardPanel;
   import func.childrensday.river.PutZongziPanel;
   import func.childrensday.river.RiverItemData;
   import net.protocol.chat.Send;
   import net.protocol.childrensDay.Send;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class ChildrensDayModule
   {
      
      public static const PAGE_ZONGZI:int = 1;
      
      public static const PAGE_RIVER:int = 2;
      
      public static const PAGE_FASHION:int = 3;
      
      private static var m_instance:ChildrensDayModule;
      
      private var m_panel:ChildrensDayPanel;
      
      private var m_GPMakePanel:GPMakeZongziPanel;
      
      private var m_putZongziPanel:PutZongziPanel;
      
      private var m_getRewardPanel:GetRewardPanel;
      
      public function ChildrensDayModule()
      {
         super();
         if(m_instance)
         {
            throw new Error("ChildrensDayModule是单例");
         }
      }
      
      public static function getInstance() : ChildrensDayModule
      {
         if(!m_instance)
         {
            m_instance = new ChildrensDayModule();
         }
         return m_instance;
      }
      
      public function openPanel(param1:int = 1) : void
      {
         if(!m_panel)
         {
            m_panel = new ChildrensDayPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         m_panel.setPage(param1);
         this.requestMetialCount();
         this.requestThrowZongziInfo();
      }
      
      public function closePanel() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      public function receiveMakeZongziComplete(param1:int) : void
      {
         if(this.m_panel)
         {
            this.m_panel.receiveMakeZongziComplete(param1);
         }
      }
      
      public function requestMake(param1:int, param2:int) : void
      {
         net.protocol.childrensDay.Send.requestMakeZongzi(param1,param2);
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.startMakeMovie();
         }
      }
      
      public function checkMaterialEnough(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:Array = ChildrensDayData.costArr[param1];
         if(!_loc4_)
         {
            return false;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            if(_loc4_[_loc3_] * param2 > ChildrensDayData.materialArr[_loc3_])
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
      
      public function checkMaxCount(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = -1;
         var _loc4_:Array = ChildrensDayData.costArr[param1];
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            if(_loc4_[_loc3_] > 0)
            {
               _loc5_ = ChildrensDayData.materialArr[_loc3_] / _loc4_[_loc3_];
               if(_loc5_ < _loc2_ || _loc2_ < 0)
               {
                  _loc2_ = _loc5_;
               }
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function refresh() : void
      {
         if(this.m_panel)
         {
            this.m_panel.refresh();
         }
      }
      
      public function receiveZongziMeterial(param1:Array) : void
      {
         ChildrensDayData.materialArr = param1;
         this.refresh();
      }
      
      public function receiveThrowZongziResult(param1:RiverItemData) : void
      {
         ChildrensDayData.riverArr[param1.index] = param1;
         this.refresh();
      }
      
      public function receiveThrowZongziInfo(param1:Array) : void
      {
         ChildrensDayData.riverArr = param1;
         this.refresh();
      }
      
      public function removeZongziInfo(param1:int) : void
      {
         var _loc3_:RiverItemData = null;
         var _loc6_:PropBaseData = null;
         var _loc5_:ChatGoods = null;
         var _loc4_:SoulSlotXmlData = null;
         var _loc2_:String = null;
         if(ChildrensDayData.riverArr[param1])
         {
            _loc3_ = ChildrensDayData.riverArr[param1];
            _loc6_ = GameData.g_propList.getProp(_loc3_.rewardInfo.rewardId);
            if(_loc6_ && _loc6_.ItemKind2 == 16)
            {
               _loc5_ = new ChatGoods();
               _loc4_ = GameData.g_soulKeyBox.getValue(_loc6_.itemId);
               if(_loc4_)
               {
                  _loc2_ = _loc4_.name;
               }
               else
               {
                  _loc2_ = _loc6_.name;
               }
               if(int(_loc3_.rewardInfo.quality * 100) == PropBaseData.QUALITY_FACTOR_ARRAY[3])
               {
                  _loc5_.putStr(1,_loc6_.name);
                  net.protocol.chat.Send.sendTextMsgItems(9,3501,_loc5_);
               }
               else if(int(_loc3_.rewardInfo.quality * 100) == PropBaseData.QUALITY_FACTOR_ARRAY[2])
               {
                  _loc5_.putStr(1,_loc2_);
                  _loc5_.putStr(2,_loc6_.name);
                  net.protocol.chat.Send.sendTextMsgItems(9,3502,_loc5_);
               }
               else if(int(_loc3_.rewardInfo.quality * 100) == PropBaseData.QUALITY_FACTOR_ARRAY[1])
               {
                  _loc5_.putStr(1,_loc2_);
                  _loc5_.putStr(2,_loc6_.name);
                  net.protocol.chat.Send.sendTextMsgItems(9,3503,_loc5_);
               }
            }
            ChildrensDayData.riverArr[param1] = null;
            this.refresh();
         }
      }
      
      public function requestMetialCount() : void
      {
         net.protocol.childrensDay.Send.requestMetialInfo();
      }
      
      public function openGPMakePanel(param1:int) : void
      {
         if(!m_GPMakePanel)
         {
            m_GPMakePanel = new GPMakeZongziPanel();
         }
         m_GPMakePanel.setCostAndOpen(param1);
      }
      
      public function clickBascket(param1:int) : void
      {
         var _loc2_:RiverItemData = ChildrensDayData.riverArr[param1];
         if(!_loc2_)
         {
            this.openThrowZongziRewardPanel(param1);
         }
         else if(_loc2_.time + 60 - int(DateManage.getInstance().getTime().time / 1000) > 0)
         {
            PromptControl.getInstance().autoDestroyText("粽子在河里飘着，最后谁会得到它呢？");
         }
         else
         {
            this.openGetThrowRewardPanel(param1);
         }
      }
      
      private function openThrowZongziRewardPanel(param1:int) : void
      {
         if(!this.m_putZongziPanel)
         {
            this.m_putZongziPanel = new PutZongziPanel();
         }
         this.m_putZongziPanel.setIndex(param1);
         this.m_putZongziPanel.show();
      }
      
      private function openGetThrowRewardPanel(param1:int) : void
      {
         if(!this.m_getRewardPanel)
         {
            this.m_getRewardPanel = new GetRewardPanel();
         }
         this.m_getRewardPanel.setIndex(param1);
         this.m_getRewardPanel.show();
      }
      
      public function requestGetReward(param1:int) : void
      {
         if(!ChildrensDayData.riverArr[param1])
         {
            PromptControl.getInstance().autoDestroyText("篮子里没有放入粽子");
            return;
         }
         var _loc2_:RiverItemData = ChildrensDayData.riverArr[param1];
         net.protocol.childrensDay.Send.requestThrowZongziReward(param1 + 1,_loc2_.zongziId);
      }
      
      public function requestPutZongzi(param1:int, param2:int) : void
      {
         net.protocol.childrensDay.Send.requestPutZongzi(param1 + 1,param2);
      }
      
      public function requestThrowZongziInfo() : void
      {
         net.protocol.childrensDay.Send.requestThrowZongziInfo();
      }
   }
}

