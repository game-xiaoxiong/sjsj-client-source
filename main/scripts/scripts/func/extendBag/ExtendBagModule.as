package func.extendBag
{
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import func.fashionRoom.extendFashionBag.ExtendBagFashionDescribePanel;
   import net.protocol.extendBag.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.backpack.BackpackControl;
   import ui.prompt.PromptControl;
   import ui.properties.TypeSetting;
   import utils.DateManage;
   
   public class ExtendBagModule
   {
      
      public static const CARD_ID:int = 24;
      
      private static var m_instance:ExtendBagModule;
      
      private var m_extendBag:ExtendBackPackItem;
      
      private var m_info:ExtendBagInfo;
      
      private var m_addTimePanel:ExtendBagAddTimePanel;
      
      private var m_infoPanel:ExtendBagExtendDescribePanel;
      
      private var m_fashionInfoPanel:ExtendBagFashionDescribePanel;
      
      private var m_hasLevelUpBag:Boolean;
      
      private var m_maxLevel:int = 11;
      
      public function ExtendBagModule()
      {
         super();
         if(m_instance)
         {
            throw new Error("ExtendBagModule是单例");
         }
         m_info = new ExtendBagInfo();
      }
      
      public static function getInstance() : ExtendBagModule
      {
         if(!m_instance)
         {
            m_instance = new ExtendBagModule();
         }
         return m_instance;
      }
      
      public function openExtendBagPanel() : void
      {
         if(!m_infoPanel)
         {
            m_infoPanel = new ExtendBagExtendDescribePanel();
         }
         if(!m_infoPanel.isPopUp)
         {
            m_infoPanel.show();
         }
      }
      
      public function openFashionExtendBagPanel() : void
      {
         if(!m_fashionInfoPanel)
         {
            m_fashionInfoPanel = new ExtendBagFashionDescribePanel();
         }
         if(!m_fashionInfoPanel.isPopUp)
         {
            m_fashionInfoPanel.show();
         }
      }
      
      public function setBagInfo(param1:int, param2:int, param3:Array, param4:int) : void
      {
         m_info.status = param1;
         m_info.time = param2;
         m_info.levelArr = param3;
         m_info.bagCount = param4;
         this.m_hasLevelUpBag = false;
         for each(var _loc5_:int in param3)
         {
            if(_loc5_ > 0)
            {
               m_hasLevelUpBag = true;
               break;
            }
         }
         this.refresh();
      }
      
      public function setBagTime(param1:int) : void
      {
         m_info.time = param1;
         this.refresh();
      }
      
      public function setBagLevel(param1:int, param2:int) : void
      {
         if(this.m_info.levelArr)
         {
            this.m_info.levelArr[param1] = param2;
         }
         this.refresh();
      }
      
      public function requestBagInfo() : void
      {
         Send.requestExtendBagInfo();
      }
      
      public function requestAddTime(param1:int) : void
      {
         Send.requestExtendBagAddTime(param1);
      }
      
      public function requestLevelUp(param1:int) : void
      {
         Send.requestExtendBagUpgrade(param1);
      }
      
      public function pushMc(param1:MovieClip) : void
      {
         this.m_extendBag = new ExtendBackPackItem(param1);
         this.refresh();
      }
      
      public function refresh() : void
      {
         if(BackpackControl.getInstance().getIsOpen() && this.m_extendBag)
         {
            this.m_extendBag.refresh();
         }
      }
      
      public function get restTime() : int
      {
         return this.m_info.time;
      }
      
      public function get restDay() : int
      {
         var _loc1_:int = DateManage.getInstance().getTime().time / 1000;
         if(this.m_info.time > _loc1_)
         {
            return int((this.m_info.time - _loc1_) / 3600 / 24 + 1);
         }
         if(this.m_info.time == 0)
         {
            return -2;
         }
         return -1;
      }
      
      public function get status() : int
      {
         return this.m_info.status;
      }
      
      public function getLevelByIndex(param1:int) : int
      {
         if(this.m_info.levelArr)
         {
            return this.m_info.levelArr[param1];
         }
         return 0;
      }
      
      public function get bagCount() : int
      {
         return this.m_info.bagCount;
      }
      
      public function useLevelUpCard() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= m_info.bagCount)
         {
            if(this.getLevelByIndex(_loc1_) <= m_maxLevel)
            {
               openLevelUpPanel(_loc1_);
               return;
            }
            _loc1_++;
         }
         var _loc3_:String = "你的扩展背包已升至满级。";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"提示",1);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function openLevelUpPanel(param1:int) : void
      {
         var _msg:String;
         var _need:int;
         var _prompt:PromptMsgCanCallBack;
         var _propData:PropBaseData;
         var onUseProp:*;
         var _index:int = param1;
         var _level:int = this.getLevelByIndex(_index);
         if(_level >= m_maxLevel)
         {
            PromptControl.getInstance().autoDestroyText("该扩展背包已达到最大等级，无法继续升级");
            return;
         }
         if(DataBackpackControl.getInstance().getCountBySubType(24) > 0)
         {
            onUseProp = function():void
            {
               Send.requestExtendBagUpgrade(_index);
            };
            _need = 1;
            _propData = GameData.g_propList.getProp(24);
            if(_level > 2)
            {
               _need = 2;
               if(_level > 4)
               {
                  _need = 3;
                  if(_level > 6)
                  {
                     _need = 4;
                     if(_level > 8)
                     {
                        _need = 5;
                     }
                  }
               }
            }
            _msg = "<p>你确定要消耗" + _need + "张" + TypeSetting.getFontColor(_propData.quality) + "[" + _propData.name + "]" + "</font>" + "提升扩展背包等级吗？</p>";
            _msg += "<p><font size=\'12\' color = \'#ff0000\'>* 提升后，背包扩展格增加为" + (_level + 1) * 6 + "格" + "</font></p>";
            _prompt = new PromptMsgCanCallBack(_msg,"提示",2,onUseProp);
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         else
         {
            if(!m_infoPanel)
            {
               m_infoPanel = new ExtendBagExtendDescribePanel();
            }
            m_infoPanel.show();
         }
      }
      
      public function openAddTimePanel() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(!m_hasLevelUpBag)
         {
            _loc2_ = "<p>你还没有升级扩展背包，无法续期。</p>";
            _loc2_ += "<p><font size=\'12\' color = \'#ff0000\'>* 点击扩展背包格可利用背包扩展魔卡将其升级</font></p>";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"提示");
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
         if(!m_addTimePanel)
         {
            m_addTimePanel = new ExtendBagAddTimePanel();
         }
         m_addTimePanel.show();
      }
      
      public function hasLevelUpBag() : Boolean
      {
         return this.m_hasLevelUpBag;
      }
   }
}

