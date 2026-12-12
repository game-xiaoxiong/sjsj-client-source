package control.data
{
   import cfg.Global;
   import control.map.MapDecorationControl;
   import control.map.MapRenderControl;
   import control.particle.DataEmitter;
   import data.ActionData;
   import data.GameData;
   import data.map.DecorationData;
   import data.map.MapData;
   import data.map.MapLayerData;
   import flash.utils.Dictionary;
   
   public final class DataMapControl
   {
      
      private static var g_instance:DataMapControl;
      
      private var m_allXmlDic:Dictionary;
      
      private var m_mapDataDic:Dictionary;
      
      public var testDay:Boolean;
      
      private var _flag:Boolean;
      
      public function DataMapControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_allXmlDic = new Dictionary();
         m_mapDataDic = new Dictionary();
      }
      
      public static function getInstance() : DataMapControl
      {
         if(g_instance == null)
         {
            g_instance = new DataMapControl();
         }
         return g_instance;
      }
      
      public function getMapData(param1:int) : MapData
      {
         var _loc3_:XML = null;
         var _loc2_:MapData = m_mapDataDic[param1];
         if(_loc2_)
         {
            return _loc2_;
         }
         var _loc4_:XML = m_allXmlDic[param1];
         if(!_loc4_)
         {
            _loc3_ = Global.g_ResourcesManager.getResXML("propScene");
            _loc4_ = _loc3_.item.(@id == param1)[0];
            if(_loc4_ == null)
            {
               return null;
            }
            m_allXmlDic[param1] = _loc4_;
         }
         _loc2_ = new MapData();
         _loc2_.id = param1;
         _loc2_.type = int(_loc4_.@type);
         if(_loc2_.type == 5)
         {
            _loc2_.type = 2;
            _loc2_.TDMonsterWave = int(_loc4_.@TDWave);
            _loc2_.isTDInstance = true;
         }
         else if(_loc2_.type == 7)
         {
            _loc2_.type = 2;
            _loc2_.isParkourInstance = true;
         }
         _loc2_.regionType = int(_loc4_.@regionType);
         _loc2_.soundName = _loc4_.@soundName;
         _loc2_.arrowsPoint = _loc4_.@arrowsPoint;
         _loc2_.name = String(_loc4_.@name);
         _loc2_.width = int(_loc4_.@width);
         _loc2_.height = int(_loc4_.@height);
         _loc2_.mapGridDataLink = String(_loc4_.@mapArr);
         _loc2_.secondName = String(_loc4_.@secondName);
         _loc2_.shadowType = int(_loc4_.@shadowType);
         _loc2_.layers = parseLayerData(_loc4_);
         _loc2_.decorations = parseDecorationData(_loc4_);
         _loc2_.particles = parsePaticleData(_loc4_);
         m_mapDataDic[param1] = _loc2_;
         return _loc2_;
      }
      
      public function changeMapLayerImage(param1:Boolean) : void
      {
         var _loc4_:MapLayerData = null;
         var _loc2_:int = 0;
         testDay = param1;
         var _loc3_:MapData = this.getMapData(10101);
         if(_loc3_)
         {
            _loc2_ = _loc3_.layers.length - 1;
            while(_loc2_ >= 0)
            {
               _loc4_ = _loc3_.layers[_loc2_];
               if(param1)
               {
                  _loc4_.img = _loc4_.oriImg;
               }
               else
               {
                  _loc4_.img = _loc4_.oriImg + "ye";
               }
               _loc2_--;
            }
            if(_loc3_.id == GameData.me.mapID)
            {
               MapRenderControl.getInstance().changeDraw = true;
               MapRenderControl.getInstance().mapScrollBitmapChange();
               MapDecorationControl.getInstance().clear();
               if(_loc3_.decorations)
               {
                  MapDecorationControl.getInstance().setDections(_loc3_.decorations,param1);
               }
            }
         }
      }
      
      private function parsePaticleData(param1:XML) : Array
      {
         var _loc6_:String = null;
         var _loc2_:Array = null;
         var _loc3_:DataEmitter = null;
         var _loc7_:String = String(param1.@particles);
         if(_loc7_ == "")
         {
            return null;
         }
         var _loc4_:Array = _loc7_.split(";");
         if(_loc4_.length == 0)
         {
            return null;
         }
         var _loc5_:Array = [];
         for each(_loc6_ in _loc4_)
         {
            _loc2_ = _loc6_.split(",");
            _loc3_ = DataParticleControl.getInstance().getEmitterDataById(_loc2_[0]);
            _loc3_.x = _loc2_[1];
            _loc3_.y = _loc2_[2];
            _loc5_.push(_loc3_);
         }
         return _loc5_;
      }
      
      private function parseDecorationData(param1:XML) : Array
      {
         var _loc4_:DecorationData = null;
         var _loc2_:Array = null;
         var _loc5_:String = String(param1.@decoration);
         if(_loc5_ == "")
         {
            return null;
         }
         var _loc3_:Array = _loc5_.split(";");
         if(_loc3_.length == 0)
         {
            return null;
         }
         var _loc6_:Array = [];
         var _loc7_:int = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc7_].split(",");
            _loc4_ = new DecorationData();
            _loc4_.id = _loc2_[0];
            _loc4_.x = _loc2_[1];
            _loc4_.y = _loc2_[2];
            _loc4_.actionData = getDecorationAct(_loc4_.id);
            _loc6_.push(_loc4_);
            _loc7_++;
         }
         return _loc6_;
      }
      
      private function getDecorationAct(param1:int) : ActionData
      {
         var _loc3_:int = param1;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("sceneArticles");
         return DataActionControl.getInstance().translateXMLtoAct(_loc2_[_loc3_]);
      }
      
      private function parseLayerData(param1:XML) : Array
      {
         var _loc3_:MapLayerData = null;
         var _loc6_:Array = null;
         var _loc2_:String = String(param1.@layers);
         var _loc4_:Array = _loc2_.split(";");
         if(_loc4_.length == 0)
         {
            return null;
         }
         var _loc7_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_].split(",");
            _loc3_ = new MapLayerData();
            _loc3_.img = _loc6_[0];
            _loc3_.oriImg = _loc6_[0];
            _loc3_.offsetY = _loc6_[1];
            _loc3_.speed = Number(_loc6_[2]);
            _loc3_.direction = _loc6_[3];
            _loc3_.autoScrollSpeed = Number(_loc6_[4]);
            _loc3_.filterColor = int(_loc6_[5]);
            _loc7_.push(_loc3_);
            _loc5_++;
         }
         return _loc7_;
      }
      
      public function getSwitchName(param1:int) : String
      {
         var _loc2_:Object = null;
         var _loc4_:Object = Global.g_ResourcesManager.getResXMLObject("mapName");
         var _loc3_:int = 3;
         for each(_loc2_ in _loc4_)
         {
            if(!(_loc2_ is String))
            {
               if(int(_loc2_.id == param1))
               {
                  return _loc2_.mapName;
               }
            }
         }
         return "";
      }
   }
}

