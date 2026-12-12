package control.load
{
   import cfg.constCFG;
   import control.DelayManage;
   import control.TweenControl;
   import control.load.data.LoadMapData;
   import control.load.data.LoadTransportData;
   import control.load.msg.AbsProxyMsg;
   import control.particle.DataEmitter;
   import flash.display.BitmapData;
   import flash.display.BitmapDataChannel;
   import flash.display.DisplayObject;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import flash.media.Sound;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.Endian;
   import utils.HashMap;
   import utils.fontStyleFormat.FontStyleReader;
   
   public class NewResManager extends EventDispatcher implements IResourceHolder
   {
      
      private var m_xmlCfgList:HashMap;
      
      private var xmlSearchBA:ByteArray;
      
      private var xmlDataBA:ByteArray;
      
      private var xmlSearchedDic:Dictionary;
      
      private var mapDataDic:Dictionary;
      
      private var m_localResourceList:Dictionary;
      
      private var m_soundDic:Dictionary;
      
      private var m_swfDataList:Dictionary;
      
      private var m_bitmapTypeList:Dictionary;
      
      private var releaseDic:Dictionary;
      
      private var m_loadedRes:Dictionary;
      
      public function NewResManager()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.initXMLData();
         this.initMapData();
         this.initSwfData();
         this.initOtherData();
      }
      
      private function initXMLData() : void
      {
         this.xmlSearchBA = new ByteArray();
         this.xmlDataBA = new ByteArray();
         this.xmlSearchedDic = new Dictionary();
         this.m_xmlCfgList = new HashMap();
      }
      
      public function parseConfigXML(param1:ByteArray, param2:Boolean = false) : void
      {
         var _loc4_:ByteArray = null;
         var _loc5_:ByteArray = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         param1.uncompress();
         var _loc3_:int = param1.readInt();
         if(param2 == false)
         {
            param1.readBytes(this.xmlSearchBA,0,_loc3_);
            param1.readBytes(this.xmlDataBA,0,param1.bytesAvailable);
         }
         else
         {
            _loc4_ = new ByteArray();
            _loc5_ = new ByteArray();
            param1.readBytes(_loc4_,0,_loc3_);
            param1.readBytes(_loc5_,0,param1.bytesAvailable);
            _loc4_.position = 0;
            while(_loc4_.position < _loc4_.length)
            {
               _loc6_ = _loc4_.readUTF();
               _loc7_ = _loc4_.readInt();
               _loc5_.position = _loc7_;
               if(_loc6_.indexOf("_object") == -1)
               {
                  this.m_xmlCfgList.put(_loc6_.toLowerCase(),XML(_loc5_.readObject()));
               }
               else
               {
                  this.m_xmlCfgList.put(_loc6_.toLowerCase(),_loc5_.readObject());
               }
            }
         }
      }
      
      private function getXMLDataIndex(param1:String) : int
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         if(this.xmlSearchedDic[param1] != null)
         {
            return this.xmlSearchedDic[param1];
         }
         this.xmlSearchBA.position = 0;
         while(this.xmlSearchBA.position < this.xmlSearchBA.length)
         {
            _loc2_ = this.xmlSearchBA.readUTF().toLocaleLowerCase();
            _loc3_ = this.xmlSearchBA.readInt();
            this.xmlSearchedDic[_loc2_] = _loc3_;
            if(_loc2_ == param1)
            {
               return _loc3_;
            }
         }
         return -1;
      }
      
      public function getResXML(param1:String) : XML
      {
         var _loc3_:int = 0;
         param1 = param1.toLowerCase();
         var _loc2_:XML = this.m_xmlCfgList.getValue(param1);
         if(_loc2_ == null)
         {
            _loc3_ = this.getXMLDataIndex(param1);
            if(_loc3_ != -1)
            {
               this.xmlDataBA.position = _loc3_;
               _loc2_ = XML(this.xmlDataBA.readObject());
               this.m_xmlCfgList.put(param1,_loc2_);
            }
         }
         return _loc2_;
      }
      
      public function getResXMLObject(param1:String) : Object
      {
         var _loc3_:int = 0;
         param1 = param1.toLowerCase() + "_object";
         var _loc2_:Object = this.m_xmlCfgList.getValue(param1);
         if(_loc2_ == null)
         {
            _loc3_ = this.getXMLDataIndex(param1);
            if(_loc3_ != -1)
            {
               this.xmlDataBA.position = _loc3_;
               _loc2_ = this.xmlDataBA.readObject();
               this.m_xmlCfgList.put(param1,_loc2_);
            }
         }
         return _loc2_;
      }
      
      private function initMapData() : void
      {
         this.mapDataDic = new Dictionary();
      }
      
      public function parseMap(param1:ByteArray) : void
      {
         param1.uncompress();
         param1.endian = Endian.BIG_ENDIAN;
         while(param1.length > param1.position + 1)
         {
            this.readMapData(param1);
         }
      }
      
      private function readMapData(param1:ByteArray) : void
      {
         var _loc8_:LoadTransportData = null;
         var _loc2_:int = param1.readInt();
         var _loc3_:int = int(param1.position);
         var _loc4_:ByteArray = new ByteArray();
         param1.readBytes(_loc4_,0,_loc2_);
         param1.position = _loc3_;
         var _loc5_:LoadMapData = new LoadMapData();
         _loc5_.id = param1.readInt();
         _loc5_.width = param1.readShort();
         _loc5_.height = param1.readShort();
         var _loc6_:int = param1.readShort();
         var _loc7_:Array = [];
         while(_loc6_-- > 0)
         {
            _loc8_ = new LoadTransportData();
            _loc8_.gridX = param1.readShort();
            _loc8_.gridY = param1.readShort();
            _loc8_.id = param1.readInt();
            _loc7_.push(_loc8_);
         }
         _loc5_.transprorts = _loc7_;
         _loc5_.blocks = new ByteArray();
         param1.readBytes(_loc5_.blocks,0,_loc2_ + _loc3_ - param1.position);
         this.mapDataDic[_loc5_.id] = _loc5_;
      }
      
      public function getLoadMapData(param1:int) : LoadMapData
      {
         return this.mapDataDic[param1];
      }
      
      public function parseFontCSS(param1:ByteArray) : void
      {
         FontStyleReader.read(param1);
      }
      
      private function initOtherData() : void
      {
         this.m_localResourceList = new Dictionary();
         this.m_soundDic = new Dictionary();
      }
      
      public function putLocalResource(param1:String, param2:Object) : void
      {
         this.m_localResourceList[param1] = param2;
      }
      
      public function loadLocalResource(param1:String) : void
      {
         if(!this.m_localResourceList[param1])
         {
            this.getLocalResource(param1);
         }
      }
      
      public function getLocalResource(param1:String, param2:IResetResource = null, param3:* = null) : *
      {
         if(Boolean(this.m_localResourceList[param1]))
         {
            return this.m_localResourceList[param1];
         }
         if(param3 == null)
         {
            param3 = param1;
         }
         ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_LOCAL,param1,param2,param3,0,AbsProxyMsg.RESOURCE_LOCAL_SOUND);
         return null;
      }
      
      public function putSound(param1:String, param2:Sound) : void
      {
         this.m_soundDic[param1] = param2;
      }
      
      public function loadingSound(param1:String, param2:* = null) : void
      {
         if(!this.m_soundDic[param1])
         {
            if(param2 == null)
            {
               param2 = param1;
            }
            ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_RESOURCE_SOUND,param1,null,param2,0,AbsProxyMsg.RESOURCE_TYPE_SOUND);
         }
      }
      
      public function getSound(param1:String, param2:IResetResource = null, param3:* = null, param4:int = 0) : Sound
      {
         if(Boolean(this.m_soundDic[param1]))
         {
            return this.m_soundDic[param1] as Sound;
         }
         if(param3 == null)
         {
            param3 = param1;
         }
         ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_RESOURCE_SOUND,param1,param2,param3,param4,AbsProxyMsg.RESOURCE_TYPE_SOUND);
         return null;
      }
      
      private function initSwfData() : void
      {
         this.m_swfDataList = new Dictionary();
         this.m_bitmapTypeList = new Dictionary();
         this.releaseDic = new Dictionary();
         this.m_loadedRes = new Dictionary();
      }
      
      public function putRes(param1:String, param2:Class) : void
      {
         this.m_swfDataList[param1] = param2;
      }
      
      public function putResBitmapData(param1:String, param2:BitmapData) : void
      {
         var _loc3_:int = int(this.m_bitmapTypeList[param1]);
         if(!this.releaseDic[_loc3_])
         {
            this.releaseDic[_loc3_] = new Dictionary();
         }
         this.releaseDic[_loc3_][param1] = param2;
      }
      
      public function hasRes(param1:String) : Boolean
      {
         return this.m_swfDataList[param1] != null || this.m_bitmapTypeList[param1] != null;
      }
      
      public function deleteRes(param1:String) : void
      {
         if(this.m_swfDataList.hasOwnProperty(param1))
         {
            delete this.m_swfDataList[param1];
         }
      }
      
      public function removeRes(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Dictionary = null;
         var _loc4_:BitmapData = null;
         if(this.m_swfDataList.hasOwnProperty(param1))
         {
            delete this.m_swfDataList[param1];
         }
         if(Boolean(this.m_bitmapTypeList[param1]))
         {
            _loc2_ = int(this.m_bitmapTypeList[param1]);
            delete this.m_bitmapTypeList[param1];
            _loc3_ = this.releaseDic[_loc2_];
            if(Boolean(_loc3_))
            {
               _loc4_ = _loc3_[param1];
               if(Boolean(_loc4_))
               {
                  _loc4_.dispose();
                  delete _loc3_[param1];
               }
            }
         }
      }
      
      public function getRandomImg(param1:DataEmitter) : BitmapData
      {
         var _loc2_:int = param1.images.length * Math.random();
         var _loc3_:String = param1.images[_loc2_];
         return this.getResForBitmap(_loc3_);
      }
      
      public function getResForDisObj(param1:String) : DisplayObject
      {
         var t_Class:* = undefined;
         var name:String = param1;
         var t_obj:* = undefined;
         try
         {
            t_Class = this.m_swfDataList[name];
            t_obj = new t_Class();
         }
         catch(e:Error)
         {
         }
         return t_obj as DisplayObject;
      }
      
      public function getResForBitmap(param1:String, param2:int = 1, param3:IResetResource = null, param4:* = null, param5:int = 0) : BitmapData
      {
         var _loc7_:BitmapData = null;
         var _loc8_:Class = null;
         var _loc9_:Class = null;
         var _loc6_:Dictionary = this.releaseDic[param2];
         if(Boolean(_loc6_))
         {
            _loc7_ = _loc6_[param1];
            if(Boolean(_loc7_))
            {
               return _loc7_;
            }
         }
         this.m_bitmapTypeList[param1] = param2;
         if(!this.m_swfDataList[param1])
         {
            if(param4 == null)
            {
               param4 = param1;
            }
            ProxyMsgControl.getInstance().sendProxyMsg(param2,param1,param3,param4,param5);
            LoadStatistic.pushLoadInfo(param1,LoadStatistic.TYPE_BITMAP);
            return this.getProxyImageByType(param2);
         }
         _loc8_ = this.m_swfDataList[param1];
         _loc9_ = this.m_swfDataList[param1 + "_alpha"];
         if(Boolean(_loc9_))
         {
            _loc7_ = this.copyAlphaFromOtherImage(_loc8_,_loc9_);
         }
         else
         {
            _loc7_ = this.copyColor(_loc8_,param5);
         }
         if(this.releaseDic[param2] == null)
         {
            this.releaseDic[param2] = new Dictionary();
         }
         this.releaseDic[param2][param1] = _loc7_;
         return _loc7_;
      }
      
      private function getProxyImageByType(param1:int) : BitmapData
      {
         if(param1 == constCFG.PROXY_RESOURCE_ICON)
         {
            return this.getResForBitmap("SJ_Common_ProxyIcon");
         }
         if(param1 == constCFG.PROXY_RESOURCE_SOUL_SMALL_AVATAR)
         {
            return this.getResForBitmap("SJ_Soul_AvatarProxy");
         }
         return null;
      }
      
      private function copyColor(param1:Class, param2:int) : BitmapData
      {
         var _loc4_:BitmapData = null;
         var _loc3_:BitmapData = new param1(1,1) as BitmapData;
         if(param2 != 0)
         {
            _loc4_ = new BitmapData(_loc3_.width,_loc3_.height,true);
            _loc4_.copyPixels(_loc3_,_loc3_.rect,new Point(0,0));
            _loc4_.copyChannel(_loc4_,_loc4_.rect,new Point(0,0),param2,BitmapDataChannel.ALPHA);
            _loc3_.dispose();
            return _loc4_;
         }
         return _loc3_;
      }
      
      private function copyAlphaFromOtherImage(param1:Class, param2:Class) : BitmapData
      {
         var _loc3_:BitmapData = new param1(1,1) as BitmapData;
         var _loc4_:BitmapData = new BitmapData(_loc3_.width,_loc3_.height,true);
         var _loc5_:BitmapData = new param2(1,1) as BitmapData;
         _loc4_.copyPixels(_loc3_,_loc3_.rect,new Point(0,0));
         _loc4_.copyChannel(_loc5_,_loc5_.rect,new Point(0,0),BitmapDataChannel.RED,BitmapDataChannel.ALPHA);
         _loc3_.dispose();
         _loc5_.dispose();
         return _loc4_;
      }
      
      public function loadingBitmap(param1:String, param2:IResetResource) : void
      {
         if(Boolean(this.m_swfDataList[param1]) || Boolean(this.m_bitmapTypeList[param1]))
         {
            DelayManage.getInstance().tweenControl = TweenControl.getInstance();
            DelayManage.getInstance().doDelay(30,this.delayResetResource,param2);
         }
         else
         {
            ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_RESOURCE_UI,param1,param2,param1);
         }
      }
      
      private function delayResetResource(param1:IResetResource) : void
      {
         param1.resetResource(null);
      }
      
      public function loadingSwf(param1:String, param2:IResetResource) : void
      {
         LoadStatistic.pushLoadInfo(param1,LoadStatistic.TYPE_SWF);
         if(Boolean(this.m_loadedRes[param1]))
         {
            DelayManage.getInstance().tweenControl = TweenControl.getInstance();
            DelayManage.getInstance().doDelay(30,this.delayResetResource,param2);
         }
         else
         {
            ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_RESOURCE_ACTIVITY,param1,param2,null,0,AbsProxyMsg.RESOURCE_TYPE_ACTIVITY);
         }
      }
      
      public function onSwfLoadingCompleted(param1:String) : void
      {
         this.m_loadedRes[param1] = true;
      }
      
      public function loadingModule(param1:String, param2:IResetResource) : void
      {
         ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_RESOURCE_MODULE,param1,param2,null,0,AbsProxyMsg.RESOURCE_TYPE_MODULE);
      }
      
      public function loadingMiniGame(param1:String, param2:IResetResource) : void
      {
         ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_RESOURCE_MINIGAME,param1,param2,null,0,AbsProxyMsg.RESOURCE_TYPE_MINIGAME);
      }
      
      public function onSwitchMap() : void
      {
         this.releaseMemory(constCFG.PROXY_RESOURCE_SKILL);
         this.releaseMemory(constCFG.PROXY_RESOURCE_MONSTER);
         this.releaseMemory(constCFG.PROXY_RESOURCE_SHOOT_ITEM);
         this.releaseMemory(constCFG.PROXY_RESOURCE_PLAYER);
      }
      
      private function releaseMemory(param1:int) : void
      {
         var _loc3_:String = null;
         var _loc4_:BitmapData = null;
         var _loc2_:Dictionary = this.releaseDic[param1];
         if(Boolean(_loc2_))
         {
            for(_loc3_ in _loc2_)
            {
               _loc4_ = _loc2_[_loc3_];
               _loc4_.dispose();
               delete _loc2_[_loc3_];
               delete this.m_bitmapTypeList[_loc3_];
            }
         }
      }
   }
}

