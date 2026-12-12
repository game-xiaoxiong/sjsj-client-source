package control.catchAnything
{
   import cfg.Global;
   import control.ICatchItem;
   import control.catchCat.CatchContainerControl;
   import event.GameEvent;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import module.ModuleWithProgressBar;
   
   public class CatchItemModule extends ModuleWithProgressBar implements ICatchItem
   {
      
      private static var g_instance:CatchItemModule;
      
      private var m_catchItemDic:Dictionary;
      
      private var m_itemStateArr:Array = [];
      
      private var m_cacheIndexData:Array = [];
      
      public function CatchItemModule()
      {
         super();
         this.m_barType = 2;
         m_catchItemDic = new Dictionary();
      }
      
      public static function getInstance() : CatchItemModule
      {
         if(!g_instance)
         {
            g_instance = new CatchItemModule();
         }
         return g_instance;
      }
      
      public function getItemCountByType(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:Array = this.m_itemStateArr[param1];
         for each(var _loc4_:int in _loc3_)
         {
            if(_loc4_ == 1)
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
      
      private function refresh(param1:int) : void
      {
      }
      
      public function pushObjectOnContainer(param1:int, param2:int, param3:DisplayObjectContainer, param4:Number = 0, param5:Number = 0, param6:int = -1, param7:Object = null) : void
      {
         switch(param2 - 1)
         {
            case 0:
               return;
            default:
               return;
         }
      }
      
      public function pushObjectOnContainerByIndex(param1:int, param2:int, param3:int, param4:Number = 0, param5:Number = 0, param6:int = -1) : void
      {
         var _loc7_:DisplayObjectContainer = CatchContainerControl.getContainer(param3);
         if(_loc7_)
         {
            pushObjectOnContainer(param1,param2,_loc7_,param4,param5,param6);
         }
         else
         {
            if(!m_cacheIndexData[param3])
            {
               m_cacheIndexData[param3] = [];
            }
            (m_cacheIndexData[param3] as Array).push([param1,param2,param3,param4,param5,param6]);
            Global.g_LocalEvents.addEventListener("ADD_CATCH_CONTAINER",onAddContainer);
         }
      }
      
      public function onAddContainer(param1:GameEvent) : void
      {
         var _loc3_:int = int(param1.Parameter);
         var _loc2_:DisplayObjectContainer = CatchContainerControl.getContainer(_loc3_);
         if(!_loc2_)
         {
            throw new Error("抛出事件之后依然找不到Container");
         }
         if(m_cacheIndexData[_loc3_] && _loc2_)
         {
            for each(var _loc4_:Array in m_cacheIndexData[_loc3_])
            {
               this.pushObjectOnContainer(_loc4_[0],_loc4_[1],_loc2_,_loc4_[3],_loc4_[4],_loc4_[5]);
            }
            delete m_cacheIndexData[_loc3_];
         }
      }
   }
}

