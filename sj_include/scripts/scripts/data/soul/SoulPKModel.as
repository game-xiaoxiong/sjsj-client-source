package data.soul
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class SoulPKModel
   {
      
      private static var m_instance:SoulPKModel;
      
      public static const select:int = 1;
      
      public static const ready:int = 2;
      
      public static const PK:int = 3;
      
      public static const KO:int = 4;
      
      public static const perfect:int = 5;
      
      public static const doubleKills:int = 6;
      
      public static const tripleKills:int = 7;
      
      public static const darkening:int = 8;
      
      public static const waiting:int = 9;
      
      public static const timeOut:int = 10;
      
      private var m_soulSlot:Dictionary;
      
      private var m_talkArr:Array;
      
      public function SoulPKModel()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : SoulPKModel
      {
         if(!m_instance)
         {
            m_instance = new SoulPKModel();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_soulSlot = new Dictionary();
         this.m_talkArr = [[],[],[],[]];
         this.translateXML();
      }
      
      public function putSlotData(param1:int, param2:int, param3:SoulSlotData) : void
      {
         var _loc4_:String = param1.toString() + "_" + param2.toString();
         this.m_soulSlot[_loc4_] = param3;
      }
      
      public function getSlotData(param1:int, param2:int) : SoulSlotData
      {
         var _loc3_:String = param1.toString() + "_" + param2.toString();
         return this.m_soulSlot[_loc3_];
      }
      
      private function translateXML() : void
      {
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("PK_talk");
         var _loc2_:XML = _loc1_.loading[0];
         this.m_talkArr[0] = this.translateXMLListToArr(_loc2_..item);
         _loc2_ = _loc1_.winner[0];
         this.m_talkArr[1] = this.translateXMLListToArr(_loc2_..item);
         _loc2_ = _loc1_.loser[0];
         this.m_talkArr[2] = this.translateXMLListToArr(_loc2_..item);
         _loc2_ = _loc1_.draw[0];
         this.m_talkArr[3] = this.translateXMLListToArr(_loc2_..item);
      }
      
      public function getTalk(param1:int) : String
      {
         if(param1 > 3)
         {
            return "";
         }
         var _loc2_:Array = this.m_talkArr[param1];
         if(!_loc2_ || _loc2_.length == 0)
         {
            return "";
         }
         var _loc3_:int = Math.random() * _loc2_.length;
         return _loc2_[_loc3_];
      }
      
      private function translateXMLListToArr(param1:XMLList) : Array
      {
         var _loc2_:XML = null;
         var _loc4_:String = null;
         var _loc3_:Array = new Array();
         for each(_loc2_ in param1)
         {
            _loc4_ = _loc2_.@text;
            _loc3_.push(_loc4_);
         }
         return _loc3_;
      }
   }
}

