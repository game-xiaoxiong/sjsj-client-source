package ui.soul.soulInfo.weaponSoul
{
   import control.DelayManage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulTreasureBaseXmlData;
   import flash.utils.Dictionary;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import ui.soul.soulInfo.weaponSoul.soulTreasure.BarrackReward;
   import ui.soul.soulInfo.weaponSoul.soulTreasure.SoulTreasureSearchData;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class SoulTreasureControl
   {
      
      public static var SOULTREASURE_OUT_CD:int = 1200;
      
      private static var g_instance:SoulTreasureControl;
      
      private var m_dicItemID:Dictionary;
      
      private var m_dicQualityItem:Dictionary;
      
      private var m_iMaxCount:int;
      
      private var m_iCurCount:int;
      
      private var m_dicSearch:Dictionary;
      
      private var m_iUsefulQuality:int;
      
      private var m_iSmeltValue:int;
      
      private var m_bUseSmelt:Boolean = false;
      
      private var m_iOldBarrackReward:int;
      
      private var m_bReadOK:Boolean = false;
      
      private var m_mcSoulTreasure:SoulTreasurePanel;
      
      private var m_mcOldBarrackReward:BarrackReward;
      
      private var m_cacheSmeltMaterial:String = "";
      
      private var m_cacheLevelUpStr:String = "";
      
      private var m_cacheCurrSmeltValue:int;
      
      private var m_cacheLevelUpUid:String = "";
      
      private var m_cacheMakeGodStr:String = "";
      
      private var m_cacheMakeGodUid:String = "";
      
      public var clickUnLock:Boolean;
      
      public function SoulTreasureControl()
      {
         var _loc1_:int = 0;
         var _loc2_:Dictionary = null;
         super();
         m_dicItemID = new Dictionary();
         m_dicSearch = new Dictionary();
         m_iMaxCount = 0;
         m_iCurCount = 0;
         m_iOldBarrackReward = 0;
         m_dicQualityItem = new Dictionary();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            _loc2_ = new Dictionary();
            m_dicQualityItem[_loc1_] = _loc2_;
            _loc1_++;
         }
         m_mcSoulTreasure = new SoulTreasurePanel();
         m_mcOldBarrackReward = new BarrackReward();
      }
      
      public static function get getInstance() : SoulTreasureControl
      {
         if(g_instance == null)
         {
            g_instance = new SoulTreasureControl();
         }
         return g_instance;
      }
      
      public function get maxCount() : int
      {
         return m_iMaxCount;
      }
      
      public function set maxCount(param1:int) : void
      {
         m_iMaxCount = param1;
      }
      
      public function get curCount() : int
      {
         return m_iCurCount;
      }
      
      public function set curCount(param1:int) : void
      {
         m_iCurCount = param1;
      }
      
      public function get oldBarrackReward() : int
      {
         return m_iOldBarrackReward;
      }
      
      public function set oldBarrackReward(param1:int) : void
      {
         m_iOldBarrackReward = param1;
      }
      
      public function get usefulQuality() : int
      {
         return m_iUsefulQuality;
      }
      
      public function set usefulQuality(param1:int) : void
      {
         m_iUsefulQuality = param1;
      }
      
      public function createCacheSemltMaterial(param1:Dictionary) : void
      {
         var _loc3_:* = null;
         if(param1)
         {
            for each(var _loc2_:String in param1)
            {
               m_cacheSmeltMaterial += getTreasureDesc(_loc2_) + ",";
            }
            m_cacheCurrSmeltValue = m_iSmeltValue;
         }
      }
      
      public function createSmeltReport(param1:int) : void
      {
         var _loc2_:Array = null;
         if(m_cacheSmeltMaterial != "")
         {
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "treasureSmelt":m_cacheSmeltMaterial,
               "curSmeltValue":m_cacheCurrSmeltValue,
               "getSmeltValue":param1
            });
            ReportLogUtils.send(_loc2_,"treasureSmelt");
            m_cacheSmeltMaterial = "";
            m_cacheCurrSmeltValue = 0;
         }
      }
      
      public function createCacheLevelUp(param1:String) : void
      {
         m_cacheLevelUpStr = getTreasureDesc(param1);
         m_cacheCurrSmeltValue = m_iSmeltValue;
         m_cacheLevelUpUid = param1;
      }
      
      public function createLevelUpReport(param1:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc2_:Array = null;
         if(param1)
         {
            if(m_cacheLevelUpStr != "")
            {
               _loc4_ = m_cacheCurrSmeltValue - m_iSmeltValue;
               _loc3_ = getTreasureDesc(m_cacheLevelUpUid);
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "treasureUse":m_cacheLevelUpStr,
                  "treasureLevelUp":_loc3_,
                  "curSmeltValue":m_iSmeltValue,
                  "useSmeltValue":_loc4_
               });
               ReportLogUtils.send(_loc2_,"treasureLevelUp");
            }
         }
         m_cacheLevelUpStr = "";
         m_cacheLevelUpUid = "";
         m_cacheCurrSmeltValue = 0;
      }
      
      public function createCacheMakeGod(param1:String) : void
      {
         m_cacheMakeGodStr = getTreasureDesc(param1);
         m_cacheMakeGodUid = param1;
      }
      
      public function createMakeGodReport(param1:Boolean) : void
      {
         var _loc2_:Array = null;
         if(param1)
         {
            if(m_cacheMakeGodStr != "")
            {
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "treasureUse":m_cacheMakeGodStr,
                  "itemUse":"突破丹"
               });
               ReportLogUtils.send(_loc2_,"treasureMakeGod");
            }
         }
         m_cacheMakeGodStr = "";
         m_cacheMakeGodUid = "";
      }
      
      private function getTreasureDesc(param1:String) : String
      {
         var _loc3_:String = "";
         var _loc2_:PropBaseData = GameData.g_goodsList.getItem(param1);
         if(_loc2_)
         {
            _loc3_ = _loc2_.name + "|" + _loc2_.treasureLevel * 10 + "级|" + _loc2_.soulTreasureShow.Name + "|" + _loc2_.itemId + "|" + _loc2_.specId;
         }
         return _loc3_;
      }
      
      public function addProp(param1:int, param2:String) : void
      {
         var _loc4_:SoulTreasureBaseXmlData = null;
         var _loc3_:PropBaseData = GameData.g_goodsList.getItem(param2);
         if(_loc3_)
         {
            _loc3_.index = param1;
            _loc4_ = SoulModel.getInstance().getSoulTreasureBase().getValue(_loc3_.itemId);
            if(_loc4_.Quality >= 5)
            {
               if(SoulTreasureControl.getInstance.clickUnLock)
               {
                  if(_loc3_.treasureLevel >= 7)
                  {
                     _loc3_.treasureProtect = true;
                  }
               }
               else
               {
                  _loc3_.treasureProtect = true;
               }
            }
            if(m_dicQualityItem[_loc4_.Quality])
            {
               m_dicQualityItem[_loc4_.Quality][param1] = param2;
            }
         }
         m_dicItemID[param1] = param2;
      }
      
      public function getProp(param1:int) : PropBaseData
      {
         var _loc2_:String = m_dicItemID[param1];
         return GameData.g_goodsList.getItem(_loc2_);
      }
      
      public function delProp(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            delete m_dicQualityItem[_loc2_][param1];
            _loc2_++;
         }
         delete m_dicItemID[param1];
      }
      
      public function clearAllStation() : void
      {
         for(var _loc1_:String in m_dicItemID)
         {
            delete m_dicItemID[_loc1_];
         }
      }
      
      public function get propDic() : Dictionary
      {
         return m_dicItemID;
      }
      
      public function getBagRest() : int
      {
         return maxCount - curCount;
      }
      
      public function getQualityDic(param1:int) : Dictionary
      {
         return m_dicQualityItem[param1];
      }
      
      public function clearSearch() : void
      {
         m_dicSearch = new Dictionary();
      }
      
      public function addSearch(param1:SoulTreasureSearchData) : void
      {
         m_dicSearch[param1.level] = param1;
      }
      
      public function getSearch(param1:int) : SoulTreasureSearchData
      {
         return m_dicSearch[param1];
      }
      
      public function checkTreasureOut() : void
      {
         if(getBagRest() <= 0)
         {
            return;
         }
         for each(var _loc1_:SoulTreasureSearchData in m_dicSearch)
         {
            if(DateManage.getInstance().getTime().time / 1000 - _loc1_.lastTime >= SOULTREASURE_OUT_CD)
            {
               Send.sendSoulTreasureOut(_loc1_.level);
            }
         }
      }
      
      public function showMainPanel() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(m_bReadOK == false)
         {
            _loc2_ = "城主你好,需要一点时间联络在外探宝的武魂，请稍等";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",3);
            _loc1_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc1_);
            return;
         }
         if(m_iOldBarrackReward == 1)
         {
            m_mcSoulTreasure.show();
         }
         else
         {
            m_mcOldBarrackReward.show();
         }
      }
      
      public function updateMainPanle() : void
      {
         if(m_mcSoulTreasure.visible == true && m_mcSoulTreasure.isPopUp == true)
         {
            m_mcSoulTreasure.Update();
         }
         SoulControl.getInstance().updateSoulPanel();
      }
      
      public function showSmeltTips(param1:Object) : void
      {
         var _loc2_:String = param1 as String;
         PromptControl.getInstance().autoDestroyTextAtPosition(_loc2_,400,200);
      }
      
      public function set ReadDataOK(param1:Boolean) : void
      {
         m_bReadOK = param1;
      }
      
      public function get ReadDataOK() : Boolean
      {
         return m_bReadOK;
      }
      
      public function get smeltValue() : int
      {
         return m_iSmeltValue;
      }
      
      public function set smeltValue(param1:int) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         if(m_bUseSmelt)
         {
            _loc2_ = "熔炼值";
            _loc3_ = param1 - m_iSmeltValue;
            if(_loc3_ >= 0)
            {
               _loc2_ += " + " + _loc3_;
            }
            else
            {
               _loc2_ += _loc3_;
            }
            DelayManage.getInstance().doDelay(0,SoulTreasureControl.getInstance.showSmeltTips,_loc2_);
            m_bUseSmelt = false;
         }
         m_iSmeltValue = param1;
      }
      
      public function setUseSmeltValue() : void
      {
         m_bUseSmelt = true;
      }
   }
}

