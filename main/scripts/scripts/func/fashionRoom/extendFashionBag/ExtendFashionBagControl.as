package func.fashionRoom.extendFashionBag
{
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import func.fashionRoom.FashionRoomControl;
   import net.protocol.extendBag.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.properties.TypeSetting;
   import utils.DateManage;
   
   public class ExtendFashionBagControl
   {
      
      public static const CARD_ID:int = 81;
      
      public static var m_instance:ExtendFashionBagControl;
      
      private var m_extendBag:ExtendFasionItem;
      
      private var m_info:ExtendFashionBagInfo;
      
      private var m_addTimePanel:ExtendFashionBagAddTimePanel;
      
      private var m_infoPanel:ExtendBagFashionDescribePanel;
      
      private var m_hasLevelUpBag:Boolean;
      
      public function ExtendFashionBagControl()
      {
         super();
         if(m_instance)
         {
            throw new Error("ExtendFashionBagControl是单例");
         }
         m_info = new ExtendFashionBagInfo();
      }
      
      public static function getInstance() : ExtendFashionBagControl
      {
         if(!m_instance)
         {
            m_instance = new ExtendFashionBagControl();
         }
         return m_instance;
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
      
      public function requestAddTime(param1:int) : void
      {
         Send.requestExtendBagAddTime(param1,5);
      }
      
      public function pushMc(param1:MovieClip) : void
      {
         this.m_extendBag = new ExtendFasionItem(param1);
         this.refresh();
      }
      
      public function refresh() : void
      {
         if(FashionRoomControl.getInstance().getIsOpen() && this.m_extendBag)
         {
            this.m_extendBag.refresh();
         }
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
      
      public function openLevelUpPanel(param1:int) : void
      {
         var _msg:String;
         var _need:int;
         var _prompt:PromptMsgCanCallBack;
         var _propData:PropBaseData;
         var onUseProp:*;
         var _index:int = param1;
         var _level:int = this.getLevelByIndex(_index);
         if(_level >= 7)
         {
            PromptControl.getInstance().autoDestroyText("该扩展时装背包已达到最大等级，无法继续升级");
            return;
         }
         if(DataBackpackControl.getInstance().getCountBySubType(81) > 0)
         {
            onUseProp = function():void
            {
               Send.requestExtendBagUpgrade(_index,5);
            };
            _need = 1;
            _propData = GameData.g_propList.getProp(81);
            if(_level > 2)
            {
               _need = 2;
               if(_level > 4)
               {
                  _need = 3;
               }
            }
            _msg = "<p>你确定要消耗" + _need + "张" + TypeSetting.getFontColor(_propData.quality) + "[" + _propData.name + "]" + "</font>" + "提升扩展时装背包等级吗？</p>";
            _msg += "<p><font size=\'12\' color = \'#ff0000\'>* 提升后，时装背包扩展格增加为" + (_level + 1) * 6 + "格" + "</font></p>";
            _prompt = new PromptMsgCanCallBack(_msg,"提示",2,onUseProp);
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         else
         {
            if(!m_infoPanel)
            {
               m_infoPanel = new ExtendBagFashionDescribePanel();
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
            _loc2_ = "<p>你还没有升级扩展时装背包，无法续期。</p>";
            _loc2_ += "<p><font size=\'12\' color = \'#ff0000\'>* 点击扩展时装背包格可利用时装背包扩展魔卡将其升级</font></p>";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"提示");
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
         if(!m_addTimePanel)
         {
            m_addTimePanel = new ExtendFashionBagAddTimePanel();
         }
         m_addTimePanel.show();
      }
      
      public function hasLevelUpBag() : Boolean
      {
         return this.m_hasLevelUpBag;
      }
   }
}

