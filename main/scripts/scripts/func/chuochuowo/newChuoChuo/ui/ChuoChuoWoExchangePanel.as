package func.chuochuowo.newChuoChuo.ui
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoCfg;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import func.chuochuowo.newChuoChuo.data.ChuoChuoConfigData;
   import func.chuochuowo.newChuoChuo.data.ChuoChuoConfigDataItem;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class ChuoChuoWoExchangePanel extends CommonWindow
   {
      
      private var m_btnExchange:SimpleButton;
      
      private var m_headHolderVec:Vector.<HeadHolderItem> = new Vector.<HeadHolderItem>();
      
      private var m_itemGotVec:Vector.<ItemGotAvatar> = new Vector.<ItemGotAvatar>();
      
      private var m_avatarGotVec:Vector.<TempGotAvatar> = new Vector.<TempGotAvatar>();
      
      private var m_TextLable:F_label;
      
      private var m_exchangeId:int;
      
      private var m_couponList:int;
      
      private var m_gridCostArr:Array;
      
      private var m_pageSize:int = 12;
      
      public function ChuoChuoWoExchangePanel()
      {
         super();
      }
      
      public function set exchangeId(param1:int) : void
      {
         m_exchangeId = param1;
      }
      
      public function get exchangeId() : int
      {
         return m_exchangeId;
      }
      
      private function updateTip(param1:int) : void
      {
         this.m_TextLable.text = "点选" + ChuoChuoConfigData.getInstance().getDataItem(param1).ruleInfo + "放置,单击卸下";
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         ChuoChuoWoModule.getInstance().copyGotAvatarArr();
         m_mainView.x = -85;
         m_mainView.y = 20;
         m_btnExchange = m_mainView["fla_ExchangeBtn"];
         m_btnExchange.addEventListener("click",onMouseClick);
         m_TextLable = new F_label(m_mainView["fla_TextLable"]);
         m_TextLable.bold = true;
         _loc1_ = 1;
         while(_loc1_ <= m_pageSize)
         {
            m_headHolderVec.push(new HeadHolderItem(m_mainView["fla_Head" + _loc1_],_loc1_));
            _loc1_++;
         }
         _loc1_ = 1;
         while(_loc1_ <= ChuoChuoWoCfg.ICON_ARR.length)
         {
            m_avatarGotVec.push(new TempGotAvatar(m_mainView["fla_HeadIconHolder" + _loc1_],_loc1_));
            m_avatarGotVec[_loc1_ - 1].update();
            _loc1_++;
         }
         _loc1_ = 1;
         while(_loc1_ <= ChuoChuoWoCfg.ICON_ITEM_ARR.length)
         {
            m_itemGotVec.push(new ItemGotAvatar(m_mainView["fla_itemHeadIconHolder" + _loc1_],_loc1_,ChuoChuoWoCfg.ICON_ITEM_ARR[_loc1_ - 1]));
            if(_loc1_ == 3)
            {
               (m_mainView["fla_itemHeadIconHolder3"] as MovieClip).visible = false;
            }
            _loc1_++;
         }
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemUpdate);
      }
      
      private function onItemUpdate(param1:LocalEvent) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < ChuoChuoWoCfg.ICON_ITEM_ARR.length)
         {
            m_itemGotVec[_loc2_].update();
            _loc2_++;
         }
         if(ChuoChuoWoModule.getInstance().discountItem > 0)
         {
            _loc4_ = DataBackpackControl.getInstance().getCountBySubType(ChuoChuoWoModule.getInstance().discountItem);
            if(_loc4_ == 0)
            {
               _loc3_ = 1;
               while(_loc3_ <= m_pageSize)
               {
                  if(m_headHolderVec[_loc3_ - 1].checkUseDiscount())
                  {
                     m_headHolderVec[_loc3_ - 1].onClear();
                     break;
                  }
                  _loc3_++;
               }
               updateExchangeAvatar();
            }
            updateBtn();
         }
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         if(!checkCanExchange())
         {
            PromptControl.getInstance().autoDestroyText("请根据规则放入相应的兑换物");
            return;
         }
         var _loc2_:Array = getCurrentPutAvatarArr();
         var _loc3_:int = m_exchangeId;
         ChuoChuoWoModule.getInstance().requestScratchExchange(m_exchangeId,ChuoChuoWoModule.getInstance().exchangeArr);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ExchangePanel";
         mainViewClass = "SJ_ExchangeHead";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.updateWhenShow();
         ChuoChuoWoModule.getInstance().copyGotAvatarArr();
         ChuoChuoWoModule.getInstance().discountItem = 0;
         _loc1_ = 1;
         while(_loc1_ <= ChuoChuoWoCfg.ICON_ARR.length)
         {
            m_avatarGotVec[_loc1_ - 1].update();
            _loc1_++;
         }
         _loc2_ = 0;
         while(_loc2_ < ChuoChuoWoCfg.ICON_ITEM_ARR.length)
         {
            m_itemGotVec[_loc2_].update();
            _loc2_++;
         }
         _loc1_ = 1;
         while(_loc1_ <= m_pageSize)
         {
            m_headHolderVec[_loc1_ - 1].clear();
            _loc1_++;
         }
         updateTip(m_exchangeId);
         updateBtn();
      }
      
      public function getCurrentPutAvatarArr() : Array
      {
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Array = [];
         ChuoChuoWoModule.getInstance().exchangeArr = [];
         var _loc2_:int = ChuoChuoWoModule.getInstance().getExchangeId();
         var _loc3_:int = 0;
         var _loc1_:ChuoChuoConfigDataItem = ChuoChuoConfigData.getInstance().getDataItem(_loc2_);
         var _loc9_:int = 0;
         if(_loc1_)
         {
            _loc4_ = _loc1_.coupon;
            _loc9_ = int(_loc1_.exchangeCondition.allowGroup[0]);
         }
         _loc6_ = 0;
         while(_loc6_ < m_pageSize)
         {
            if(m_headHolderVec[_loc6_].getAvatarId() != -1)
            {
               if(m_headHolderVec[_loc6_].checkUseDiscount())
               {
                  if(_loc4_ && _loc4_.length > 0)
                  {
                     _loc5_ = 0;
                     while(_loc5_ < _loc4_.length)
                     {
                        if(_loc4_[_loc5_][0] == m_headHolderVec[_loc6_].getAvatarId())
                        {
                           _loc3_ = int(_loc4_[_loc5_][1]);
                           break;
                        }
                        _loc5_++;
                     }
                  }
                  _loc7_ = 0;
                  while(_loc7_ < _loc3_)
                  {
                     _loc8_.push(_loc9_);
                     _loc7_++;
                  }
               }
               else
               {
                  _loc8_.push(m_headHolderVec[_loc6_].getAvatarId());
                  ChuoChuoWoModule.getInstance().exchangeArr.push(m_headHolderVec[_loc6_].getAvatarId());
               }
            }
            _loc6_++;
         }
         ChuoChuoWoModule.getInstance().discountCount = _loc3_;
         return _loc8_;
      }
      
      private function checkCanExchange() : Boolean
      {
         var _loc1_:Array = getCurrentPutAvatarArr();
         return ChuoChuoWoModule.getInstance().checkConditionMatch(m_exchangeId,_loc1_);
      }
      
      public function updateBtn() : void
      {
         if(checkCanExchange())
         {
            m_btnExchange.filters = [];
         }
         else
         {
            m_btnExchange.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      public function setExchangeAvatar(param1:int, param2:int = 0) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(checkCanExchange())
         {
            return;
         }
         var _loc3_:int = ChuoChuoWoModule.getInstance().getConditionAvatarNum(m_exchangeId);
         if(param2 > 0)
         {
            clearAvatar(_loc3_,param2);
         }
         _loc4_ = 1;
         while(_loc4_ <= _loc3_)
         {
            if(m_headHolderVec[_loc4_ - 1].isClear)
            {
               m_headHolderVec[_loc4_ - 1].addBitmap(param1,param2);
               if(param2 == 0)
               {
                  _loc5_ = ChuoChuoWoModule.getInstance().getTempAvatarNum(param1);
                  ChuoChuoWoModule.getInstance().setTempAvatarNum(param1,_loc5_ - 1);
               }
               else
               {
                  updateBtn();
               }
               break;
            }
            _loc4_++;
         }
      }
      
      private function clearAvatar(param1:int, param2:int) : void
      {
         var _loc6_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:int = 0;
         var _loc11_:Array = getCurrentPutAvatarArr();
         var _loc4_:int = ChuoChuoWoModule.getInstance().getExchangeId();
         var _loc3_:ChuoChuoConfigDataItem = ChuoChuoConfigData.getInstance().getDataItem(_loc4_);
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         if(_loc3_)
         {
            _loc6_ = _loc3_.coupon;
            _loc8_ = _loc3_.exchangeCondition.avatarNum;
            if(_loc6_ && _loc6_.length > 0)
            {
               _loc9_ = 0;
               while(_loc9_ < _loc6_.length)
               {
                  if(_loc6_[_loc9_][0] == param2)
                  {
                     _loc7_ = int(_loc6_[_loc9_][1]);
                     break;
                  }
                  _loc9_++;
               }
            }
            _loc5_ = _loc11_.length + _loc7_ - _loc8_;
         }
         if(_loc5_ > 0)
         {
            _loc10_ = 1;
            while(_loc10_ <= _loc5_)
            {
               m_headHolderVec[_loc11_.length - _loc10_].onClear();
               _loc10_++;
            }
         }
      }
      
      public function clearAllExchangeAvatar() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            if(m_headHolderVec[_loc1_].checkUseDiscount())
            {
               m_headHolderVec[_loc1_].onClear();
            }
            else
            {
               m_headHolderVec[_loc1_].clear();
            }
            _loc1_++;
         }
      }
      
      public function updateTempGotGrid(param1:int) : void
      {
         m_avatarGotVec[param1 - 1].update();
      }
      
      public function updateExchangeAvatar() : void
      {
         if(!checkCanExchange())
         {
            clearAllExchangeAvatar();
         }
      }
      
      public function getHolderNum(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_pageSize)
         {
            if(m_headHolderVec[_loc2_].getAvatarId() == param1)
            {
               _loc3_++;
            }
            _loc2_++;
         }
         return _loc3_;
      }
   }
}

