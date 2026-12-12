package control.map
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.load.data.LoadMapData;
   import control.load.data.LoadTransportData;
   import control.map.astar.FindPathControl;
   import control.map.search.Node;
   import data.TestResult;
   import data.map.MapData;
   import data.map.TransportData;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import utils.DisplayTool;
   
   public final class MapGridControl
   {
      
      public static const COLOR_BLANK:uint = 2281701631;
      
      public static const COLOR_BLOCK:uint = 2298413056;
      
      public static const COLOR_TRANS:uint = 2281766911;
      
      public static const COLOR_BREACKABLE:uint = 2298413311;
      
      public static const GRID_STATE_BLANK:int = 0;
      
      public static const GRID_STATE_BLOCK:int = 1;
      
      public static const GRID_STATE_TRANS:int = 2;
      
      public static const GRID_STATE_BREACKABLE:int = 3;
      
      private static var g_instance:MapGridControl;
      
      private var m_mapData:MapData;
      
      public var m_mapGridBtd:BitmapData;
      
      private var m_mapGridBtdOrg:BitmapData;
      
      private var m_mapGridW:int;
      
      private var m_mapGridH:int;
      
      private var m_transDic:Dictionary;
      
      private var m_debugGrid:Bitmap;
      
      private var m_debugPath:Shape;
      
      private var m_debugGrids:Shape;
      
      private var m_enableSwitch:Boolean;
      
      private var m_enableDebug:Boolean;
      
      private var m_transportNum:int;
      
      private var m_limitArr:Array;
      
      public function MapGridControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : MapGridControl
      {
         if(g_instance == null)
         {
            g_instance = new MapGridControl();
         }
         return g_instance;
      }
      
      public function get mapGridH() : int
      {
         return m_mapGridH;
      }
      
      public function get mapGridW() : int
      {
         return m_mapGridW;
      }
      
      public function get enableDebug() : Boolean
      {
         return m_enableDebug;
      }
      
      public function get mapDataWidth() : Number
      {
         return m_mapData.width;
      }
      
      public function set enableDebug(param1:Boolean) : void
      {
         m_enableDebug = param1;
         if(param1)
         {
            m_debugGrid.bitmapData = m_mapGridBtd;
            m_debugGrid.width = m_mapData.width;
            m_debugGrid.height = m_mapData.height;
            drawDebugGrid();
            MapDecorationControl.getInstance().drawDebug();
            Global.g_SceneManager.addChildToScene(m_debugGrid,2);
            Global.g_SceneManager.addChildToScene(m_debugGrids,2);
            Global.g_SceneManager.addChildToScene(m_debugPath,2);
         }
         else
         {
            DisplayTool.removeFromStage(m_debugGrid);
            DisplayTool.removeFromStage(m_debugPath);
            DisplayTool.removeFromStage(m_debugGrids);
         }
      }
      
      private function init() : void
      {
         m_debugGrid = new Bitmap();
         m_debugPath = new Shape();
         m_debugGrids = new Shape();
      }
      
      public function drawDebugPath(param1:Array) : void
      {
         var _loc2_:Node = null;
         var _loc3_:int = 0;
         if(m_enableDebug)
         {
            m_debugPath.graphics.clear();
            if(param1 == null)
            {
               return;
            }
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               _loc2_ = param1[_loc3_];
               m_debugPath.graphics.beginFill(16764159);
               m_debugPath.graphics.drawRect(_loc2_.x * m_mapGridW,_loc2_.y * m_mapGridH,m_mapGridW,m_mapGridH);
               _loc3_++;
            }
         }
      }
      
      public function enableLimitSwitch(param1:int) : void
      {
         m_limitArr = [];
         m_limitArr[param1] = true;
         this.m_enableSwitch = true;
      }
      
      private function drawDebugGrid() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         m_debugGrids.graphics.clear();
         m_debugGrids.graphics.lineStyle(1,0);
         _loc1_ = 0;
         while(_loc1_ < m_mapGridBtd.height)
         {
            _loc2_ = 0;
            while(_loc2_ < m_mapGridBtd.width)
            {
               m_debugGrids.graphics.drawRect(_loc2_ * m_mapGridW,_loc1_ * m_mapGridH,m_mapGridW,m_mapGridH);
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function switchMap(param1:MapData) : void
      {
         var _loc2_:* = null;
         var _loc3_:int = 0;
         clear();
         m_mapData = param1;
         seeIfShowMapTransport();
         _loc3_ = param1.id;
         m_mapGridBtd = parseByteArrayToBitmapData(LoadingConf.g_resManager.getLoadMapData(_loc3_));
         m_mapGridBtdOrg = m_mapGridBtd.clone();
         enableDebug = m_enableDebug;
      }
      
      private function seeIfShowMapTransport() : void
      {
         if(m_mapData.type == 2 || m_mapData.type == 5)
         {
            enableSwitch = false;
         }
         else
         {
            enableSwitch = true;
         }
      }
      
      public function getGridXYByMapXY(param1:int, param2:int) : Point
      {
         return new Point(int(param1 / m_mapGridW),int(param2 / m_mapGridH));
      }
      
      public function parseByteArrayToBitmapData(param1:LoadMapData) : BitmapData
      {
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:LoadTransportData = null;
         var _loc13_:TransportData = null;
         var _loc5_:int = 0;
         var _loc10_:int = int(param1.width);
         var _loc3_:int = int(param1.height);
         m_mapGridW = m_mapData.width / _loc10_;
         m_mapGridH = m_mapData.height / _loc3_;
         FindPathControl.getInstance().initMapGrid(_loc10_,_loc3_);
         var _loc4_:BitmapData = new BitmapData(_loc10_,_loc3_,true,0);
         var _loc12_:int = -1;
         _loc4_.lock();
         var _loc11_:int = 0;
         var _loc2_:int = 0;
         while(_loc11_ < _loc3_)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc10_)
            {
               _loc5_ = _loc11_ * _loc10_ + _loc2_;
               _loc6_ = _loc5_ % 8;
               _loc8_ = _loc5_ / 8;
               _loc9_ = int(param1.blocks[_loc8_]);
               _loc12_ = _loc9_ >> _loc6_ & 1;
               FindPathControl.getInstance().initNodeStatus(_loc2_,_loc11_,true);
               if(_loc12_ == 1)
               {
                  _loc4_.setPixel32(_loc2_,_loc11_,2298413056);
                  FindPathControl.getInstance().initNodeStatus(_loc2_,_loc11_,false);
               }
               else if(_loc12_ == 0)
               {
                  _loc4_.setPixel32(_loc2_,_loc11_,2281701631);
               }
               _loc2_++;
            }
            _loc11_++;
         }
         m_transportNum = 0;
         for each(_loc7_ in param1.transprorts)
         {
            _loc4_.setPixel32(_loc7_.gridX,_loc7_.gridY,2281766911);
            _loc13_ = new TransportData();
            _loc13_.gridX = _loc7_.gridX;
            _loc13_.gridY = _loc7_.gridY;
            _loc13_.id = _loc7_.id;
            m_transDic[_loc7_.gridX + ":" + _loc7_.gridY] = _loc13_;
            m_transportNum = m_transportNum + 1;
         }
         _loc4_.unlock();
         return _loc4_;
      }
      
      private function parseGridDataToBitmapData(param1:String) : BitmapData
      {
         var _loc6_:int = 0;
         var _loc2_:TransportData = null;
         var _loc5_:int = 0;
         var _loc3_:Array = param1.split(",\r\n");
         var _loc4_:Array = _loc3_[0].split(",");
         var _loc9_:int = int(_loc3_.length);
         var _loc10_:int = int(_loc4_.length);
         this.m_mapGridW = this.m_mapData.width / _loc10_;
         this.m_mapGridH = this.m_mapData.height / _loc9_;
         var _loc7_:BitmapData = new BitmapData(_loc10_,_loc9_,true,0);
         var _loc8_:int = -1;
         _loc7_.lock();
         while(_loc5_ < _loc9_)
         {
            _loc4_ = _loc3_[_loc5_].split(",");
            _loc6_ = 0;
            while(_loc6_ < _loc10_)
            {
               _loc8_ = int(_loc4_[_loc6_]);
               if(_loc8_ == 1)
               {
                  _loc7_.setPixel32(_loc6_,_loc5_,2298413056);
               }
               else if(_loc8_ == 0)
               {
                  _loc7_.setPixel32(_loc6_,_loc5_,2281701631);
               }
               else
               {
                  _loc7_.setPixel32(_loc6_,_loc5_,2281766911);
                  _loc2_ = new TransportData();
                  _loc2_.gridX = _loc6_;
                  _loc2_.gridY = _loc5_;
                  _loc2_.id = _loc8_;
                  this.m_transDic[_loc6_ + ":" + _loc5_] = _loc2_;
               }
               _loc6_++;
            }
            _loc5_++;
         }
         _loc7_.unlock();
         return _loc7_;
      }
      
      public function get transportData() : Dictionary
      {
         return m_transDic;
      }
      
      public function getCellValue(param1:int, param2:int) : int
      {
         if(param1 < 0 || param1 >= m_mapGridBtd.width || (param2 < 0 || param2 >= m_mapGridBtd.height))
         {
            return 1;
         }
         var _loc3_:uint = this.m_mapGridBtd.getPixel32(param1,param2);
         switch(_loc3_)
         {
            case 2281701631:
               return 0;
            case 2298413056:
               return 1;
            case 2281766911:
               return 2;
            case 2298413311:
               return 3;
            default:
               throw Error("地图格子状态错误" + param1 + ":" + param2 + ":" + _loc3_.toString(16));
         }
      }
      
      public function setCellStateByItem(param1:int, param2:int, param3:int, param4:int, param5:uint) : void
      {
         var _loc7_:int = 0;
         var _loc10_:int = (param3 - 1) / this.m_mapGridW;
         var _loc11_:int = (param4 + m_mapGridH / 2 - 1) / this.m_mapGridH;
         var _loc8_:int = (param1 - param3 * 0.5) / this.m_mapGridW;
         var _loc9_:int;
         var _loc6_:int = _loc9_ = (param2 - param4) / this.m_mapGridH;
         while(_loc6_ <= _loc9_ + _loc11_)
         {
            _loc7_ = _loc8_;
            while(_loc7_ <= _loc8_ + _loc10_)
            {
               this.setCellState(_loc7_,_loc6_,param5);
               _loc7_++;
            }
            _loc6_++;
         }
      }
      
      public function getNearestWalkableGrid(param1:int, param2:int) : Point
      {
         var _loc3_:int = param1 / this.m_mapGridW;
         var _loc4_:int = param2 / this.m_mapGridH;
         return null;
      }
      
      public function setCellState(param1:int, param2:int, param3:int) : void
      {
         switch(param3)
         {
            case 0:
               this.m_mapGridBtd.setPixel32(param1,param2,2281701631);
               break;
            case 1:
               this.m_mapGridBtd.setPixel32(param1,param2,2298413056);
               break;
            case 3:
               this.m_mapGridBtd.setPixel32(param1,param2,2298413311);
         }
         if(param3 == 0)
         {
            this.m_mapGridBtd.setPixel32(param1,param2,this.m_mapGridBtdOrg.getPixel32(param1,param2));
         }
      }
      
      public function hitTestMapHurt(param1:Number, param2:Number, param3:Number, param4:Number) : TestResult
      {
         var _loc7_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:TestResult = new TestResult(true,true,0,false);
         if(!m_mapGridBtd)
         {
            return _loc12_;
         }
         var _loc8_:int = param1 / m_mapGridW;
         var _loc9_:int = param2 / m_mapGridH;
         var _loc14_:int = param3 / m_mapGridW;
         var _loc13_:int = param4 / m_mapGridH;
         if(_loc8_ > _loc14_)
         {
            _loc7_ = -1;
         }
         else
         {
            _loc7_ = 1;
         }
         var _loc10_:int = (_loc14_ - _loc8_) * _loc7_;
         var _loc6_:int = -1;
         var _loc5_:int = 1;
         while(_loc5_ <= _loc10_)
         {
            _loc11_ = _loc8_ + _loc5_ * _loc7_;
            if(_loc9_ < m_mapGridBtd.height)
            {
               if(getCellValue(_loc11_,_loc9_) == 1)
               {
                  _loc6_ = _loc11_ - 1 * _loc7_;
                  break;
               }
            }
            _loc5_++;
         }
         if(_loc6_ == -1)
         {
            _loc6_ = _loc8_;
         }
         _loc12_.value = _loc6_ * m_mapGridW;
         return _loc12_;
      }
      
      public function checkCanMove(param1:Number, param2:Number) : Boolean
      {
         var _loc4_:int = param1 / m_mapGridW;
         var _loc5_:int = param2 / m_mapGridH;
         var _loc3_:int = this.getCellValue(_loc4_,_loc5_);
         if(_loc3_ != 1)
         {
            return true;
         }
         return false;
      }
      
      public function mapBoardCheckY(param1:Number, param2:Number, param3:Number, param4:Number) : int
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc11_:Boolean = false;
         var _loc12_:int = 0;
         var _loc9_:int = param1 / m_mapGridW;
         var _loc10_:int = param2 / m_mapGridH;
         var _loc14_:int = param3 / m_mapGridW;
         var _loc13_:int = param4 / m_mapGridH;
         if(_loc13_ > m_mapGridBtd.height)
         {
            _loc13_ = m_mapGridBtd.height;
         }
         else if(_loc13_ < 0)
         {
            _loc13_ = 0;
         }
         if(param2 <= param4)
         {
            _loc8_ = 1;
         }
         else
         {
            _loc8_ = -1;
         }
         var _loc6_:int = Math.abs(_loc13_ - _loc10_);
         if(_loc6_ == 0)
         {
            _loc5_ = this.getCellValue(_loc9_,_loc13_);
            if(_loc5_ != 1)
            {
               _loc7_ = param4;
            }
            else
            {
               _loc7_ = param2;
            }
            return _loc7_;
         }
         if(_loc8_ == 1)
         {
            _loc12_ = _loc10_;
            while(_loc12_ <= _loc13_)
            {
               _loc5_ = this.getCellValue(_loc9_,_loc12_);
               if(_loc5_ == 1)
               {
                  _loc7_ = _loc12_ * this.m_mapGridH - 1;
                  _loc11_ = true;
                  break;
               }
               _loc12_++;
            }
            if(!_loc11_)
            {
               _loc7_ = param4;
            }
         }
         else
         {
            _loc12_ = _loc10_;
            while(_loc12_ >= _loc13_)
            {
               _loc5_ = this.getCellValue(_loc9_,_loc12_);
               if(_loc5_ == 1)
               {
                  _loc7_ = (_loc12_ + 1) * this.m_mapGridH + 1;
                  _loc11_ = true;
                  break;
               }
               _loc12_--;
            }
            if(!_loc11_)
            {
               _loc7_ = param4;
            }
         }
         return _loc7_;
      }
      
      public function checkMoveEndValue(param1:Point, param2:int, param3:Point) : Point
      {
         var _loc4_:int = param1.x + param3.x * param2;
         var _loc5_:int = param1.y + param3.y;
         _loc4_ = this.mapBoardCheckX(param1.x,param1.y,_loc4_,_loc5_);
         _loc5_ = this.mapBoardCheckY(_loc4_,param1.y,_loc4_,_loc5_);
         return new Point(_loc4_,_loc5_);
      }
      
      public function mapBoardCheckX(param1:Number, param2:Number, param3:Number, param4:Number) : int
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:int = 0;
         var _loc5_:Boolean = false;
         var _loc12_:int = 0;
         var _loc9_:int = param1 / this.m_mapGridW;
         var _loc10_:int = param2 / this.m_mapGridH;
         var _loc14_:int = param3 / this.m_mapGridW;
         var _loc13_:int = param4 / this.m_mapGridH;
         if(_loc14_ > this.m_mapGridBtd.width)
         {
            _loc14_ = this.m_mapGridBtd.width;
         }
         else if(_loc14_ < 0)
         {
            _loc14_ = 0;
         }
         if(param1 <= param3)
         {
            _loc8_ = 1;
         }
         else
         {
            _loc8_ = -1;
         }
         var _loc6_:int = Math.abs(_loc14_ - _loc9_);
         if(_loc6_ == 0)
         {
            _loc11_ = this.getCellValue(_loc14_,_loc10_);
            if(_loc11_ != 1)
            {
               _loc7_ = param3;
            }
            else
            {
               _loc7_ = param1;
            }
            return _loc7_;
         }
         if(_loc8_ == 1)
         {
            _loc12_ = _loc9_;
            while(_loc12_ <= _loc14_)
            {
               _loc11_ = this.getCellValue(_loc12_,_loc10_);
               if(_loc11_ == 1)
               {
                  _loc7_ = _loc12_ * this.m_mapGridW - 1;
                  _loc5_ = true;
                  break;
               }
               _loc12_++;
            }
            if(!_loc5_)
            {
               _loc7_ = param3;
            }
         }
         else
         {
            _loc12_ = _loc9_;
            while(_loc12_ >= _loc14_)
            {
               _loc11_ = this.getCellValue(_loc12_,_loc10_);
               if(_loc11_ == 1)
               {
                  _loc7_ = (_loc12_ + 1) * this.m_mapGridW + 1;
                  _loc5_ = true;
                  break;
               }
               _loc12_--;
            }
            if(!_loc5_)
            {
               _loc7_ = param3;
            }
         }
         return _loc7_;
      }
      
      public function hitTestMap(param1:Number, param2:Number, param3:Number, param4:Number) : TestResult
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc11_:TestResult = new TestResult(true,true,0,false);
         if(!m_mapGridBtd)
         {
            return _loc11_;
         }
         var _loc6_:BitmapData = m_mapGridBtd;
         var _loc8_:int = param1 / m_mapGridW;
         var _loc9_:int = param2 / m_mapGridH;
         var _loc13_:int = param3 / m_mapGridW;
         var _loc12_:int = param4 / m_mapGridH;
         if(_loc13_ < 0 || _loc13_ >= _loc6_.width || (_loc12_ < 0 || _loc12_ >= _loc6_.height))
         {
            return _loc11_;
         }
         var _loc10_:int = getCellValue(_loc13_,_loc12_);
         if(_loc10_ == 0)
         {
            _loc11_.ceaseX = false;
            _loc11_.ceaseY = false;
            _loc11_.value = 0;
            _loc11_.walkable = true;
         }
         else if(_loc10_ == 1)
         {
            if(param1 != param3 && param2 != param4)
            {
               _loc5_ = getCellValue(_loc8_,_loc12_);
               _loc7_ = getCellValue(_loc13_,_loc9_);
               if(_loc5_ == 0)
               {
                  _loc11_.ceaseX = true;
                  _loc11_.ceaseY = false;
                  _loc11_.value = 0;
                  _loc11_.walkable = true;
               }
               else if(_loc7_ == 0)
               {
                  _loc11_.ceaseX = false;
                  _loc11_.ceaseY = true;
                  _loc11_.value = 0;
                  _loc11_.walkable = true;
               }
               else
               {
                  _loc11_.ceaseX = true;
                  _loc11_.ceaseY = true;
                  _loc11_.value = 0;
                  _loc11_.walkable = false;
               }
            }
            else
            {
               _loc11_.ceaseX = true;
               _loc11_.ceaseY = true;
               _loc11_.value = 0;
               _loc11_.walkable = false;
            }
         }
         else if(_loc10_ == 2)
         {
            _loc11_.ceaseX = false;
            _loc11_.ceaseY = false;
            _loc11_.value = m_transDic[_loc13_ + ":" + _loc12_].id;
            _loc11_.walkable = true;
         }
         if(m_enableSwitch == false)
         {
            _loc11_.value = 0;
         }
         if(m_enableSwitch && m_limitArr && !m_limitArr[_loc11_.value])
         {
            _loc11_.value = 0;
         }
         return _loc11_;
      }
      
      public function getTransportMapIdByMapXY(param1:int, param2:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:int = param1 / m_mapGridW;
         var _loc6_:int = param2 / m_mapGridH;
         var _loc5_:int = getCellValue(_loc4_,_loc6_);
         if(_loc5_ == 2)
         {
            _loc3_ = int(m_transDic[_loc4_ + ":" + _loc6_].id);
            if(this.m_limitArr && !this.m_limitArr[_loc3_] && MapTransportControl.getInstance().hasTransport(_loc3_))
            {
               return 0;
            }
            return _loc3_;
         }
         return 0;
      }
      
      public function get enableSwitch() : Boolean
      {
         return m_enableSwitch;
      }
      
      public function set enableSwitch(param1:Boolean) : void
      {
         if(!param1)
         {
            this.m_limitArr = null;
         }
         m_enableSwitch = param1;
      }
      
      public function enableAll() : void
      {
         this.m_limitArr = null;
         m_enableSwitch = true;
      }
      
      public function get transportNum() : int
      {
         return this.m_transportNum;
      }
      
      public function clear() : void
      {
         if(m_mapGridBtd)
         {
            m_mapGridBtd.dispose();
         }
         if(m_mapGridBtdOrg)
         {
            m_mapGridBtdOrg.dispose();
         }
         m_mapGridBtd = null;
         m_mapGridBtdOrg = null;
         m_transDic = new Dictionary();
      }
   }
}

