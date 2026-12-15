declare module '@apiverve/randomimage' {
  export interface randomimageOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface randomimageResponse {
    status: string;
    error: string | null;
    data: RandomImageData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface RandomImageData {
      category:  null | string;
      count:     number | null;
      images:    Image[];
      expiresAt: Date | null;
  }
  
  interface Image {
      id:       null | string;
      category: null | string;
      title:    null | string;
      license:  null | string;
      url:      null | string;
      width:    number | null;
      height:   number | null;
      format:   null | string;
  }

  export default class randomimageWrapper {
    constructor(options: randomimageOptions);

    execute(callback: (error: any, data: randomimageResponse | null) => void): Promise<randomimageResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: randomimageResponse | null) => void): Promise<randomimageResponse>;
    execute(query?: Record<string, any>): Promise<randomimageResponse>;
  }
}
