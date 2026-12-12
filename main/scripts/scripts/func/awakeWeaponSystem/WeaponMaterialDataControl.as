package func.awakeWeaponSystem
{
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   import func.awakeWeaponSystem.configData.WeaponMaterialConfigData;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import utils.CommonUtils;
   import utils.HashMap;
   import utils.ReportLogUtils;
   
   public class WeaponMaterialDataControl
   {
      
      private static var g_instance:WeaponMaterialDataControl;
      
      private var initMaterial:Boolean;
      
      private var m_materialCountDic:Dictionary;
      
      private var m_typeArrDic:Dictionary;
      
      public function WeaponMaterialDataControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_materialCountDic = new Dictionary();
         m_typeArrDic = new Dictionary();
      }
      
      public static function getInstance() : WeaponMaterialDataControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new WeaponMaterialDataControl();
         return g_instance;
      }
      
      public function receiveMaterial(param1:int, param2:int) : void
      {
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc3_:Array = null;
         if(m_materialCountDic[param1] == null)
         {
            m_materialCountDic[param1] = 0;
            if(WeaponMaterialConfigData.getInstance().getItem(param1))
            {
               _loc6_ = WeaponMaterialConfigData.getInstance().getItem(param1).starLevel;
            }
            else
            {
               PromptControl.getInstance().debugText(param1 + "物品没有配置星级,赶快去配啊！！",1);
               _loc6_ = 0;
            }
         }
         var _loc5_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc5_ && _loc5_.ItemKind2 == 177)
         {
            if(!m_materialCountDic[param1] && initMaterial || m_materialCountDic[param1] && param2 > m_materialCountDic[param1])
            {
               _loc4_ = "未知";
               switch(SoulControl.getInstance().getLotteryPanelTab() - 1)
               {
                  case 0:
                     _loc4_ = "抽奖";
                     break;
                  case 1:
                     _loc4_ = "令牌兑换";
                     break;
                  case 3:
                     _loc4_ = "鬼花酿兑换";
               }
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Item":_loc5_.name,
                  "getNum":param2 - m_materialCountDic[param1],
                  "totalNum":param2,
                  "getWay":_loc4_
               });
               ReportLogUtils.send(_loc3_,"soulSealItemGet");
            }
         }
         m_materialCountDic[param1] = param2;
         createArrByType(0,param1,param2);
         createArrByType(_loc6_,param1,param2);
         initMaterial = true;
      }
      
      public function getItemHashByType(param1:int) : HashMap
      {
         return m_typeArrDic[param1] as HashMap;
      }
      
      public function getItemArrByType(param1:int) : Array
      {
         if(m_typeArrDic[param1] == null)
         {
            return [];
         }
         return m_typeArrDic[param1] as Array;
      }
      
      public function getSealItemList(param1:int = 0) : Array
      {
         var _loc3_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         var _loc5_:Array = m_typeArrDic[0] as Array;
         if(_loc5_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc5_.length)
            {
               _loc3_ = GameData.g_propList.getProp(_loc5_[_loc4_]);
               if(_loc3_ && _loc3_.ItemKind2 == 177 || _loc3_.ItemKind2 == 178)
               {
                  if(_loc3_.ItemKind2 != param1)
                  {
                     _loc3_.curHeapNum = getItemCount(_loc5_[_loc4_]);
                     _loc2_.push(_loc3_);
                  }
               }
               _loc4_++;
            }
         }
         return _loc2_;
      }
      
      public function getDeityWeaponMaterialList(param1:int = 0) : Array
      {
         var _loc3_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         var _loc5_:Array = m_typeArrDic[0] as Array;
         if(_loc5_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc5_.length)
            {
               _loc3_ = GameData.g_propList.getProp(_loc5_[_loc4_]);
               if(_loc3_ && _loc3_.ItemKind2 == 202)
               {
                  if(_loc3_.ItemKind2 != param1)
                  {
                     _loc3_.curHeapNum = getItemCount(_loc5_[_loc4_]);
                     _loc2_.push(_loc3_);
                  }
               }
               _loc4_++;
            }
         }
         return _loc2_;
      }
      
      public function getItemCount(param1:int) : int
      {
         if(m_materialCountDic[param1] == null)
         {
            return 0;
         }
         return m_materialCountDic[param1];
      }
      
      private function createDicByType(param1:int, param2:int, param3:int) : void
      {
         if(m_typeArrDic[param1] == null)
         {
            m_typeArrDic[param1] = new HashMap();
            (m_typeArrDic[param1] as HashMap).put(param2,param3);
         }
         else
         {
            (m_typeArrDic[param1] as HashMap).put(param2,param3);
         }
      }
      
      private function createArrByType(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:Array = m_typeArrDic[param1] as Array;
         if(_loc4_ == null)
         {
            _loc4_ = [];
            if(param3 != 0)
            {
               _loc4_.push(param2);
            }
            m_typeArrDic[param1] = _loc4_;
         }
         else if(_loc4_.indexOf(param2) == -1 && param3 > 0)
         {
            _loc4_.push(param2);
         }
         else if(_loc4_.indexOf(param2) != -1 && param3 <= 0)
         {
            _loc4_.splice(_loc4_.indexOf(param2),1);
         }
      }
      
      public function checkEnough(param1:PropBaseData) : Boolean
      {
         if(getItemCount(param1.itemId) >= param1.curHeapNum)
         {
            return true;
         }
         return false;
      }
   }
}

